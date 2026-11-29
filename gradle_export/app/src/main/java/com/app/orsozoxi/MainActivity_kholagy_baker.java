package com.app.orsozoxi;

import android.app.Activity;
import android.app.DatePickerDialog;
import android.app.Dialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.DatePicker;
import android.widget.ExpandableListView;
import android.widget.ListAdapter;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.Toast;
import androidx.core.view.PointerIconCompat;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Adapters.KholagAdapter;
import com.app.orsozoxi.Beans.SaintPrefs;
import com.app.orsozoxi.Beans.Saints;
import com.app.orsozoxi.KholgayBeans.ApplicationDialogs;
import com.app.orsozoxi.KholgayBeans.KatamarasNewItem;
import com.app.orsozoxi.KholgayBeans.KholagyAllow;
import com.app.orsozoxi.KholgayBeans.KholagyContentLa7n;
import com.app.orsozoxi.KholgayBeans.khloagyContentItem;
import com.app.orsozoxi.KholgayBeans.kholagyIndexItem;
import com.app.orsozoxi.KholgayBeans.kholagyItem;
import com.app.orsozoxi.Others.SavePrefs;
import com.app.orsozoxi.Views.NonScrollListView;
import com.app.orsozoxi.saints.SaintsHelper;
import com.facebook.share.internal.ShareConstants;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import com.hieupt.android.standalonescrollbar.StandaloneScrollBar;
import com.hieupt.android.standalonescrollbar.ViewExtensionsKt;
import com.hieupt.android.standalonescrollbar.view.NestedScrollView2;
import com.huawei.hms.push.constant.RemoteMessageConst;
import com.ibm.icu.util.CopticCalendar;
import com.navdrawer.SimpleSideDrawer;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.schedulers.Schedulers;
import java.io.InputStream;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Iterator;
import java.util.Locale;
import java.util.concurrent.Callable;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.poifs.filesystem.POIFSFileSystem;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;

/* JADX INFO: loaded from: classes3.dex */
public class MainActivity_kholagy_baker extends BaseActivity {
    static final int DATE_DIALOG_ID = 999;
    private static final int SWIPE_MAX_OFF_PATH = 250;
    private static final int SWIPE_MIN_DISTANCE = 250;
    private static final int SWIPE_THRESHOLD_VELOCITY = 500;
    private static boolean araCopAva = true;
    private static boolean arabicAva = true;
    private static boolean copAva = true;
    private static boolean english = true;
    private static boolean salwatSary = false;
    ArrayAdapter<String> adapterglav;
    private CheckBox arabicBox;
    private CheckBox arabicCopticBox;
    private CheckBox copticBox;
    private int dayy;
    private CheckBox englishBox;
    private Typeface faceltr;
    private boolean foundArabic;
    private boolean foundArabicCoptic;
    private boolean foundCoptic;
    private boolean foundEnglish;
    private GestureDetector gestureDetector2;
    private kholagyItem items;
    private katamarsReaders kat;
    private KholagAdapter kholagAdapter;
    private KholagyContentLa7n kholagyContentLa7n;
    private NonScrollListView listViewFootballLegend;
    private ProgressDialog loadingDialog;
    private BakeAshyarReaders mBakerAshyaReaders;
    private CopticCalendar mTodayCopticCalendar;
    private int monthh;
    private ArrayList<Saints> saintSavedList;
    private CheckBox salwatSarya;
    Spinner spinner;
    private int yearr;
    int[] itemsNum = null;
    private int idAndFontColumn = 0;
    private int titleColumn = 1;
    private int subTitleColumn = 2;
    private int arabicColumn = 3;
    private int arabicCopticColumn = 4;
    private int coptiColumn = 5;
    private int subTitleSaryColumn = 6;
    private int arabicSaryColumn = 7;
    private int arabicCopticSaryColumn = 8;
    private int coptiSaryColumn = 9;
    private int englishColumn = 11;
    private String type = "";
    private String typePath = "";
    private boolean specialData = false;
    private boolean isSanaksar = false;
    private boolean katamarasExcelSpecialData = false;
    String xmlString = "";
    private DatePickerDialog.OnDateSetListener datePickerListener = new AnonymousClass9();

    @Override // com.app.orsozoxi.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().addFlags(128);
        setContentView(R.layout.activity_kholagy_baker);
        this.type = getIntent().getStringExtra(ShareConstants.MEDIA_TYPE);
        ((CollapsingToolbarLayout) findViewById(R.id.toolbar_layout)).setTitle(getString(R.string.baker));
        this.gestureDetector2 = new GestureDetector(new SwipeDetector());
        ViewExtensionsKt.attachTo((StandaloneScrollBar) findViewById(R.id.scrollbar), (NestedScrollView2) findViewById(R.id.v_nested));
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        Calendar calendar = Calendar.getInstance();
        this.yearr = calendar.get(1);
        this.monthh = calendar.get(2);
        this.dayy = calendar.get(5);
        ((Button) findViewById(R.id.btn_melady_cal)).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity_kholagy_baker.this.showDialog(999);
            }
        });
        SaintPrefs saintPrefs = (SaintPrefs) new SavePrefs((Activity) this, (Class<?>) SaintPrefs.class).load();
        if (saintPrefs != null && saintPrefs.getSaintsList() != null) {
            this.saintSavedList = saintPrefs.getSaintsList();
        }
        if ("baker".equals(this.type)) {
            this.typePath = "kholagy/baker/the_year_all_index.xls";
        }
        KholagyAllow.setAllowSary(true);
        this.spinner = (Spinner) findViewById(R.id.spinner11);
        NonScrollListView nonScrollListView = (NonScrollListView) findViewById(R.id.liss1);
        this.listViewFootballLegend = nonScrollListView;
        nonScrollListView.setDivider(null);
        this.listViewFootballLegend.setClickable(false);
        this.gestureDetector2 = new GestureDetector(new SwipeDetector());
        init();
        this.spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker.3
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                MainActivity_kholagy_baker.this.items.getKholagyIndexs().get(MainActivity_kholagy_baker.this.spinner.getSelectedItemPosition()).getId();
                MainActivity_kholagy_baker.this.listViewFootballLegend.setVisibility(0);
                MainActivity_kholagy_baker.this.loadLa7n();
            }
        });
        this.arabicBox = (CheckBox) findViewById(R.id.radio_arabic_kh);
        this.copticBox = (CheckBox) findViewById(R.id.radio_coptic_kh);
        this.arabicCopticBox = (CheckBox) findViewById(R.id.radio_ara_cop_kh);
        this.englishBox = (CheckBox) findViewById(R.id.radio_english_kh);
        this.salwatSarya = (CheckBox) findViewById(R.id.radio_salwat);
        this.arabicBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker.4
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (MainActivity_kholagy_baker.this.foundArabicCoptic || MainActivity_kholagy_baker.this.foundCoptic || MainActivity_kholagy_baker.this.foundEnglish || MainActivity_kholagy_baker.this.copticBox.isEnabled() || MainActivity_kholagy_baker.this.arabicCopticBox.isEnabled() || MainActivity_kholagy_baker.this.englishBox.isEnabled()) {
                    if (MainActivity_kholagy_baker.this.arabicCopticBox.isEnabled() || MainActivity_kholagy_baker.this.copticBox.isChecked()) {
                        if (MainActivity_kholagy_baker.this.copticBox.isEnabled() || MainActivity_kholagy_baker.this.arabicCopticBox.isEnabled()) {
                            if (MainActivity_kholagy_baker.copAva || MainActivity_kholagy_baker.araCopAva || MainActivity_kholagy_baker.english) {
                                boolean unused = MainActivity_kholagy_baker.arabicAva = z;
                                MainActivity_kholagy_baker.this.update();
                                return;
                            } else {
                                Toast.makeText(MainActivity_kholagy_baker.this.getApplicationContext(), R.string.choose_lang, 1).show();
                                MainActivity_kholagy_baker.this.arabicBox.setChecked(true);
                                return;
                            }
                        }
                        MainActivity_kholagy_baker.this.arabicBox.setChecked(true);
                        return;
                    }
                    MainActivity_kholagy_baker.this.arabicBox.setChecked(true);
                    return;
                }
                boolean unused2 = MainActivity_kholagy_baker.arabicAva = true;
                MainActivity_kholagy_baker.this.update();
            }
        });
        this.copticBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker.5
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (MainActivity_kholagy_baker.arabicAva || MainActivity_kholagy_baker.araCopAva || MainActivity_kholagy_baker.english) {
                    if (MainActivity_kholagy_baker.this.arabicCopticBox.isEnabled() || MainActivity_kholagy_baker.this.arabicBox.isChecked()) {
                        boolean unused = MainActivity_kholagy_baker.copAva = z;
                        MainActivity_kholagy_baker.this.update();
                        return;
                    } else {
                        MainActivity_kholagy_baker.this.copticBox.setChecked(true);
                        return;
                    }
                }
                Toast.makeText(MainActivity_kholagy_baker.this.getApplicationContext(), R.string.choose_lang, 1).show();
                MainActivity_kholagy_baker.this.copticBox.setChecked(true);
            }
        });
        this.arabicCopticBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker.6
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (MainActivity_kholagy_baker.copAva || MainActivity_kholagy_baker.arabicAva || MainActivity_kholagy_baker.english) {
                    boolean unused = MainActivity_kholagy_baker.araCopAva = z;
                    MainActivity_kholagy_baker.this.update();
                } else {
                    Toast.makeText(MainActivity_kholagy_baker.this.getApplicationContext(), R.string.choose_lang, 1).show();
                    MainActivity_kholagy_baker.this.arabicCopticBox.setChecked(true);
                }
            }
        });
        this.englishBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker.7
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (MainActivity_kholagy_baker.copAva || MainActivity_kholagy_baker.arabicAva || MainActivity_kholagy_baker.araCopAva) {
                    boolean unused = MainActivity_kholagy_baker.english = z;
                    MainActivity_kholagy_baker.this.update();
                } else {
                    Toast.makeText(MainActivity_kholagy_baker.this.getApplicationContext(), R.string.choose_lang, 1).show();
                    MainActivity_kholagy_baker.this.englishBox.setChecked(true);
                }
            }
        });
        this.salwatSarya.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker.8
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                boolean unused = MainActivity_kholagy_baker.salwatSary = z;
                MainActivity_kholagy_baker.this.update();
            }
        });
    }

    public void readData() {
        this.isSanaksar = false;
        int selectedItemPosition = this.spinner.getSelectedItemPosition();
        this.specialData = false;
        String id = this.items.getKholagyIndexs().get(selectedItemPosition).getId();
        if (this.items.getKholagyIndexs().get(selectedItemPosition).getId() != null && this.items.getKholagyIndexs().get(selectedItemPosition).getId().substring(0, 3).equals("937")) {
            this.kholagyContentLa7n = new KholagyContentLa7n();
            ArrayList<khloagyContentItem> arrayList = new ArrayList<>();
            if (this.kat.isNewKatamarasFromExcel && this.kat.isReadSoomKeber && this.kat.katamarasDay != null) {
                this.katamarasExcelSpecialData = true;
                this.kholagyContentLa7n.setFontID(this.kat.katamarasDay.getFontID());
                KatamarasNewItem bakerBibleInto = this.kat.katamarasDay.getBakerBibleInto();
                if (bakerBibleInto != null) {
                    khloagyContentItem khloagycontentitem = new khloagyContentItem();
                    khloagycontentitem.setKatamarasNewItem(bakerBibleInto);
                    arrayList.add(khloagycontentitem);
                }
                KatamarasNewItem bakerMzmor = this.kat.katamarasDay.getBakerMzmor();
                if (bakerMzmor != null) {
                    khloagyContentItem khloagycontentitem2 = new khloagyContentItem();
                    khloagycontentitem2.setKatamarasNewItem(bakerMzmor);
                    arrayList.add(khloagycontentitem2);
                }
                this.kholagyContentLa7n.setContent(arrayList);
                return;
            }
            for (int i = 0; i < this.kat.mzmorBaker.size(); i++) {
                khloagyContentItem khloagycontentitem3 = new khloagyContentItem();
                khloagycontentitem3.setTitleOrComment(true);
                khloagycontentitem3.setTitleOrComment(this.kat.mzmorBaker.get(i));
                arrayList.add(khloagycontentitem3);
                this.kholagyContentLa7n.setContent(arrayList);
                this.specialData = true;
                this.katamarasExcelSpecialData = false;
            }
            return;
        }
        if (this.items.getKholagyIndexs().get(selectedItemPosition).getId() != null && this.items.getKholagyIndexs().get(selectedItemPosition).getId().substring(0, 3).equals("940")) {
            this.kholagyContentLa7n = new KholagyContentLa7n();
            ArrayList<khloagyContentItem> arrayList2 = new ArrayList<>();
            if (this.kat.isNewKatamarasFromExcel && this.kat.isReadSoomKeber && this.kat.katamarasDay != null) {
                this.katamarasExcelSpecialData = true;
                this.kholagyContentLa7n.setFontID(this.kat.katamarasDay.getFontID());
                KatamarasNewItem bakerBible = this.kat.katamarasDay.getBakerBible();
                if (bakerBible != null) {
                    khloagyContentItem khloagycontentitem4 = new khloagyContentItem();
                    khloagycontentitem4.setKatamarasNewItem(bakerBible);
                    arrayList2.add(khloagycontentitem4);
                    this.kholagyContentLa7n.setContent(arrayList2);
                    return;
                }
                return;
            }
            for (int i2 = 0; i2 < this.kat.engelBaker.size(); i2++) {
                khloagyContentItem khloagycontentitem5 = new khloagyContentItem();
                khloagycontentitem5.setTitleOrComment(true);
                khloagycontentitem5.setTitleOrComment(this.kat.engelBaker.get(i2));
                arrayList2.add(khloagycontentitem5);
                this.kholagyContentLa7n.setContent(arrayList2);
                this.specialData = true;
                this.katamarasExcelSpecialData = false;
            }
            return;
        }
        if (this.items.getKholagyIndexs().get(selectedItemPosition).getId() != null && this.items.getKholagyIndexs().get(selectedItemPosition).getId().equals("222222")) {
            this.kholagyContentLa7n = new KholagyContentLa7n();
            ArrayList<khloagyContentItem> arrayList3 = new ArrayList<>();
            if (this.kat.isNewKatamarasFromExcel && this.kat.isReadSoomKeber && this.kat.katamarasDay != null) {
                this.katamarasExcelSpecialData = true;
                this.kholagyContentLa7n.setFontID(this.kat.katamarasDay.getFontID());
                ArrayList<KatamarasNewItem> nbwat = this.kat.katamarasDay.getNbwat();
                if (nbwat == null || nbwat.size() <= 0) {
                    return;
                }
                for (int i3 = 0; i3 < nbwat.size(); i3++) {
                    khloagyContentItem khloagycontentitem6 = new khloagyContentItem();
                    if (i3 == 0) {
                        khloagycontentitem6.setNbwat(true);
                        khloagycontentitem6.setFirstNbwah(true);
                    } else {
                        khloagycontentitem6.setNbwat(true);
                        khloagycontentitem6.setFirstNbwah(false);
                    }
                    khloagycontentitem6.setKatamarasNewItem(nbwat.get(i3));
                    arrayList3.add(khloagycontentitem6);
                }
                this.kholagyContentLa7n.setContent(arrayList3);
                return;
            }
            for (int i4 = 0; i4 < this.kat.nabwoatData.size(); i4++) {
                khloagyContentItem khloagycontentitem7 = new khloagyContentItem();
                khloagycontentitem7.setTitleOrComment(true);
                khloagycontentitem7.setTitleOrComment(this.kat.nabwoatData.get(i4));
                arrayList3.add(khloagycontentitem7);
                this.kholagyContentLa7n.setContent(arrayList3);
                this.specialData = true;
                this.katamarasExcelSpecialData = false;
            }
            return;
        }
        if (this.items.getKholagyIndexs().get(selectedItemPosition).getId() != null && this.items.getKholagyIndexs().get(selectedItemPosition).getId().equals("333333")) {
            this.specialData = false;
            this.katamarasExcelSpecialData = false;
            readExcelGroupOfFiles(getApplicationContext(), SaintsHelper.getArbaNaqosList(this, this.mTodayCopticCalendar, "psalmodySanawy/Saints_Doxology.xls", this.mBakerAshyaReaders.eidName));
            return;
        }
        this.specialData = false;
        this.katamarasExcelSpecialData = false;
        readExcelFile(id, getApplicationContext(), id + ".xls", false, this.items.getKholagyIndexs().get(selectedItemPosition).isReadFromZoksologyOfApsalmodySanawy());
    }

    public boolean isBetweenInclusive(CopticCalendar copticCalendar, CopticCalendar copticCalendar2, CopticCalendar copticCalendar3) {
        CopticCalendar copticCalendar4 = (CopticCalendar) copticCalendar.clone();
        CopticCalendar copticCalendar5 = (CopticCalendar) copticCalendar2.clone();
        CopticCalendar copticCalendar6 = (CopticCalendar) copticCalendar3.clone();
        copticCalendar4.set(11, 0);
        copticCalendar4.set(12, 0);
        copticCalendar4.set(13, 0);
        copticCalendar4.set(14, 0);
        copticCalendar5.set(11, 0);
        copticCalendar5.set(12, 0);
        copticCalendar5.set(13, 0);
        copticCalendar5.set(14, 0);
        copticCalendar6.set(11, 0);
        copticCalendar6.set(12, 0);
        copticCalendar6.set(13, 0);
        copticCalendar6.set(14, 0);
        long timeInMillis = copticCalendar4.getTimeInMillis();
        long timeInMillis2 = copticCalendar5.getTimeInMillis();
        long timeInMillis3 = copticCalendar6.getTimeInMillis();
        return timeInMillis >= Math.min(timeInMillis2, timeInMillis3) && timeInMillis <= Math.max(timeInMillis2, timeInMillis3);
    }

    private void init() {
        this.loadingDialog = ApplicationDialogs.showLoadingDialog(this, getString(R.string.plz_wait));
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m7292lambda$init$0$comapporsozoxiMainActivity_kholagy_baker();
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker$$ExternalSyntheticLambda1
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) throws Exception {
                this.f$0.m7293lambda$init$1$comapporsozoxiMainActivity_kholagy_baker((Boolean) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$init$0$com-app-orsozoxi-MainActivity_kholagy_baker, reason: not valid java name */
    /* synthetic */ Boolean m7292lambda$init$0$comapporsozoxiMainActivity_kholagy_baker() throws Exception {
        this.kat = new katamarsReaders(this, true);
        this.mBakerAshyaReaders = new BakeAshyarReaders(this, true);
        getCalendarForCurrentDay(true);
        Log.d("orso", "Eiiiiiiiiiiid=" + this.mBakerAshyaReaders.eidName);
        getSelectedPsalmodyForDay(getApplicationContext());
        return false;
    }

    /* JADX INFO: renamed from: lambda$init$1$com-app-orsozoxi-MainActivity_kholagy_baker, reason: not valid java name */
    /* synthetic */ void m7293lambda$init$1$comapporsozoxiMainActivity_kholagy_baker(Boolean bool) throws Exception {
        ApplicationDialogs.dismissLoadingDialog(this.loadingDialog);
        setSpinner(this.items);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadLa7n() {
        this.loadingDialog = ApplicationDialogs.showLoadingDialog(this, getString(R.string.plz_wait));
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker$$ExternalSyntheticLambda2
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m7294lambda$loadLa7n$2$comapporsozoxiMainActivity_kholagy_baker();
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker$$ExternalSyntheticLambda3
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) throws Exception {
                this.f$0.m7295lambda$loadLa7n$3$comapporsozoxiMainActivity_kholagy_baker((Boolean) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$loadLa7n$2$com-app-orsozoxi-MainActivity_kholagy_baker, reason: not valid java name */
    /* synthetic */ Boolean m7294lambda$loadLa7n$2$comapporsozoxiMainActivity_kholagy_baker() throws Exception {
        readData();
        return false;
    }

    /* JADX INFO: renamed from: lambda$loadLa7n$3$com-app-orsozoxi-MainActivity_kholagy_baker, reason: not valid java name */
    /* synthetic */ void m7295lambda$loadLa7n$3$comapporsozoxiMainActivity_kholagy_baker(Boolean bool) throws Exception {
        int i = 0;
        ((NestedScrollView2) findViewById(R.id.v_nested)).scrollTo(0, 0);
        if (this.katamarasExcelSpecialData) {
            if (this.kholagyContentLa7n.getContent() == null) {
                this.kholagyContentLa7n.setContent(new ArrayList<>());
            }
            KholagAdapter kholagAdapter = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), this.kholagyContentLa7n.getContent(), true, true, true, true, this.specialData, this.isSanaksar, this.katamarasExcelSpecialData);
            this.kholagAdapter = kholagAdapter;
            this.listViewFootballLegend.setAdapter((ListAdapter) kholagAdapter);
            ApplicationDialogs.dismissLoadingDialog(this.loadingDialog);
            return;
        }
        if (this.specialData) {
            KholagyContentLa7n kholagyContentLa7n = this.kholagyContentLa7n;
            if (kholagyContentLa7n == null || kholagyContentLa7n.getContent() == null || this.kholagyContentLa7n.getContent().size() <= 0) {
                ArrayList<khloagyContentItem> arrayList = new ArrayList<>();
                khloagyContentItem khloagycontentitem = new khloagyContentItem();
                khloagycontentitem.setTitleOrComment(true);
                khloagycontentitem.setTitleOrComment("");
                arrayList.add(khloagycontentitem);
                this.kholagyContentLa7n.setContent(arrayList);
                KholagAdapter kholagAdapter2 = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), this.kholagyContentLa7n.getContent(), true, true, true, true, this.specialData, this.isSanaksar, false);
                this.kholagAdapter = kholagAdapter2;
                this.listViewFootballLegend.setAdapter((ListAdapter) kholagAdapter2);
            } else {
                KholagAdapter kholagAdapter3 = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), this.kholagyContentLa7n.getContent(), true, true, true, true, this.specialData, this.isSanaksar, false);
                this.kholagAdapter = kholagAdapter3;
                this.listViewFootballLegend.setAdapter((ListAdapter) kholagAdapter3);
            }
            ApplicationDialogs.dismissLoadingDialog(this.loadingDialog);
            return;
        }
        this.spinner.getSelectedItemPosition();
        boolean z = copAva;
        boolean z2 = arabicAva;
        boolean z3 = araCopAva;
        boolean z4 = english;
        KholagyContentLa7n kholagyContentLa7n2 = this.kholagyContentLa7n;
        if (kholagyContentLa7n2 == null || kholagyContentLa7n2.getContent() == null || this.kholagyContentLa7n.getContent().size() <= 0) {
            ArrayList<khloagyContentItem> arrayList2 = new ArrayList<>();
            khloagyContentItem khloagycontentitem2 = new khloagyContentItem();
            khloagycontentitem2.setTitleOrComment(true);
            khloagycontentitem2.setTitleOrComment("");
            arrayList2.add(khloagycontentitem2);
            this.kholagyContentLa7n.setContent(arrayList2);
            if (salwatSary) {
                this.kholagAdapter = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), this.kholagyContentLa7n.getContent(), true, true, true, true, this.specialData, this.isSanaksar, this.katamarasExcelSpecialData);
            } else {
                ArrayList arrayList3 = new ArrayList();
                while (i < this.kholagyContentLa7n.getContent().size()) {
                    if (!this.kholagyContentLa7n.getContent().get(i).isSary()) {
                        arrayList3.add(this.kholagyContentLa7n.getContent().get(i));
                    }
                    i++;
                }
                this.kholagAdapter = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), arrayList3, arabicAva, copAva, araCopAva, english, false, false, false);
            }
            this.listViewFootballLegend.setAdapter((ListAdapter) this.kholagAdapter);
        } else {
            if (salwatSary) {
                this.kholagAdapter = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), this.kholagyContentLa7n.getContent(), z2, z, z3, z4, this.specialData, this.isSanaksar, false);
            } else {
                ArrayList arrayList4 = new ArrayList();
                while (i < this.kholagyContentLa7n.getContent().size()) {
                    if (!this.kholagyContentLa7n.getContent().get(i).isSary()) {
                        arrayList4.add(this.kholagyContentLa7n.getContent().get(i));
                    }
                    i++;
                }
                this.kholagAdapter = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), arrayList4, arabicAva, copAva, araCopAva, english, false, false, false);
            }
            this.listViewFootballLegend.setAdapter((ListAdapter) this.kholagAdapter);
        }
        ApplicationDialogs.dismissLoadingDialog(this.loadingDialog);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void update() {
        boolean z;
        int selectedItemPosition = this.spinner.getSelectedItemPosition();
        kholagyItem kholagyitem = this.items;
        if (kholagyitem != null && kholagyitem.getKholagyIndexs() != null && selectedItemPosition < this.items.getKholagyIndexs().size()) {
            String id = this.items.getKholagyIndexs().get(selectedItemPosition).getId();
            if (id.equals("108") || id.equals("100")) {
                return;
            }
        }
        if (this.arabicCopticBox.isEnabled()) {
            z = false;
        } else {
            araCopAva = false;
            z = true;
        }
        if (!salwatSary) {
            ArrayList arrayList = new ArrayList();
            KholagyContentLa7n kholagyContentLa7n = this.kholagyContentLa7n;
            if (kholagyContentLa7n != null && kholagyContentLa7n.getContent() != null) {
                for (int i = 0; i < this.kholagyContentLa7n.getContent().size(); i++) {
                    if (!this.kholagyContentLa7n.getContent().get(i).isSary()) {
                        arrayList.add(this.kholagyContentLa7n.getContent().get(i));
                    }
                }
            }
            KholagyContentLa7n kholagyContentLa7n2 = this.kholagyContentLa7n;
            if (kholagyContentLa7n2 == null || kholagyContentLa7n2.getFontID() == null) {
                this.kholagAdapter = new KholagAdapter(this, null, arrayList, arabicAva, copAva, araCopAva, english, false, false, false);
            } else {
                this.kholagAdapter = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), arrayList, arabicAva, copAva, araCopAva, english, false, false, false);
            }
            this.listViewFootballLegend.setAdapter((ListAdapter) this.kholagAdapter);
        } else {
            KholagyContentLa7n kholagyContentLa7n3 = this.kholagyContentLa7n;
            if (kholagyContentLa7n3 != null && kholagyContentLa7n3.getContent() != null) {
                KholagAdapter kholagAdapter = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), this.kholagyContentLa7n.getContent(), arabicAva, copAva, araCopAva, english, false, false, false);
                this.kholagAdapter = kholagAdapter;
                this.listViewFootballLegend.setAdapter((ListAdapter) kholagAdapter);
            }
        }
        if (z) {
            araCopAva = z;
        }
    }

    public void setSpinner(kholagyItem kholagyitem) {
        if (kholagyitem == null || kholagyitem.getKholagyIndexs() == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < kholagyitem.getKholagyIndexs().size(); i++) {
            arrayList.add(kholagyitem.getKholagyIndexs().get(i).getTitle());
        }
        ArrayAdapter<String> arrayAdapter = new ArrayAdapter<>(this, R.layout.spinner_item_white, arrayList);
        this.adapterglav = arrayAdapter;
        arrayAdapter.setDropDownViewResource(R.layout.spinner_item_black);
        this.spinner.setAdapter((SpinnerAdapter) this.adapterglav);
        if ("zoxlogies".equals(this.type) || "apsalies".equals(this.type)) {
            this.spinner.performClick();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void getSelectedPsalmodyForDay(Context context) {
        Exception exc;
        int i;
        int i2;
        try {
            HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(context.getAssets().open(this.typePath))).getSheetAt(0);
            this.items = new kholagyItem();
            ArrayList arrayList = new ArrayList();
            new kholagyIndexItem();
            Iterator<Row> itRowIterator = sheetAt.rowIterator();
            if (itRowIterator.hasNext()) {
                try {
                    itRowIterator.next();
                } catch (Exception e) {
                    exc = e;
                    exc.printStackTrace();
                }
            }
            boolean z = false;
            int columnIndex = 0;
            while (itRowIterator.hasNext()) {
                if (!z) {
                    Iterator<Cell> itCellIterator = ((HSSFRow) itRowIterator.next()).cellIterator();
                    while (itCellIterator.hasNext()) {
                        HSSFCell hSSFCell = (HSSFCell) itCellIterator.next();
                        Log.d(RemoteMessageConst.Notification.TAG, "Columnndex" + hSSFCell.getColumnIndex() + "Cell Value: " + hSSFCell.toString());
                        String strDecodeText = app.decodeText(this, "orsozoxi".getBytes(), hSSFCell.toString());
                        if (!TextUtils.isEmpty(strDecodeText) && this.mBakerAshyaReaders.eidName.toLowerCase().equals(strDecodeText.toLowerCase())) {
                            columnIndex = hSSFCell.getColumnIndex();
                            break;
                        }
                    }
                    z = true;
                } else {
                    HSSFRow hSSFRow = (HSSFRow) itRowIterator.next();
                    if (hSSFRow.getCell(columnIndex) != null && !TextUtils.isEmpty(hSSFRow.getCell(columnIndex).toString())) {
                        String strDecodeText2 = app.decodeText(this, "orsozoxi".getBytes(), hSSFRow.getCell(columnIndex).toString());
                        if (!TextUtils.isEmpty(strDecodeText2) && strDecodeText2.contains("1")) {
                            kholagyIndexItem kholagyindexitem = new kholagyIndexItem();
                            if (hSSFRow.getCell(0) != null && !TextUtils.isEmpty(hSSFRow.getCell(0).toString())) {
                                String strDecodeText3 = app.decodeText(this, "orsozoxi".getBytes(), hSSFRow.getCell(0).toString());
                                if (strDecodeText3 != null && !TextUtils.isEmpty(strDecodeText3)) {
                                    kholagyindexitem.setId(getIdFromFloatCell(strDecodeText3));
                                }
                                if (hSSFRow.getCell(1) != null && !TextUtils.isEmpty(hSSFRow.getCell(1).toString())) {
                                    kholagyindexitem.setTitle(app.decodeText(this, "orsozoxi".getBytes(), hSSFRow.getCell(1).toString()));
                                    arrayList.add(kholagyindexitem);
                                }
                            }
                        }
                    }
                }
            }
            try {
                this.items.setKholagyIndexs(SaintsHelper.addSaintsToIndexes(this, this.mTodayCopticCalendar, arrayList, SaintsHelper.ZOXOLOGY, "444444", "psalmodySanawy/Saints_Doxology.xls", this.mBakerAshyaReaders.eidName, SaintsHelper.ZOXOLOGY_SUB_BAKER));
                for (int i3 = 0; i3 < this.items.getKholagyIndexs().size(); i3++) {
                    if (this.items.getKholagyIndexs().get(i3).getId() != null && this.items.getKholagyIndexs().get(i3).getId().equals("666666")) {
                        this.specialData = false;
                        this.katamarasExcelSpecialData = false;
                        this.items.getKholagyIndexs().get(i3).setTitle("اوشية المياه");
                        int i4 = new CopticCalendar().get(1);
                        CopticCalendar copticCalendar = new CopticCalendar();
                        copticCalendar.set(i4, 1, 10);
                        CopticCalendar copticCalendar2 = new CopticCalendar();
                        copticCalendar2.set(i4, 4, 10);
                        CopticCalendar copticCalendar3 = new CopticCalendar();
                        copticCalendar3.set(i4, 4, 11);
                        CopticCalendar copticCalendar4 = new CopticCalendar();
                        copticCalendar4.set(i4, 9, 11);
                        if (isBetweenInclusive(this.mTodayCopticCalendar, copticCalendar, copticCalendar2)) {
                            this.items.getKholagyIndexs().get(i3).setTitle("اوشية الزروع");
                            i2 = PointerIconCompat.TYPE_GRAB;
                        } else if (isBetweenInclusive(this.mTodayCopticCalendar, copticCalendar3, copticCalendar4)) {
                            this.items.getKholagyIndexs().get(i3).setTitle("اوشية الاهوية والثمار");
                            i2 = PointerIconCompat.TYPE_GRABBING;
                        } else {
                            i2 = PointerIconCompat.TYPE_ZOOM_OUT;
                        }
                        this.items.getKholagyIndexs().get(i3).setId(String.valueOf(i2));
                    } else if (this.items.getKholagyIndexs().get(i3).getId() != null && this.items.getKholagyIndexs().get(i3).getId().equals("777777")) {
                        this.specialData = false;
                        this.katamarasExcelSpecialData = false;
                        this.items.getKholagyIndexs().get(i3).setTitle("اوشية المياه");
                        int i5 = new CopticCalendar().get(1);
                        CopticCalendar copticCalendar5 = new CopticCalendar();
                        copticCalendar5.set(i5, 1, 10);
                        CopticCalendar copticCalendar6 = new CopticCalendar();
                        copticCalendar6.set(i5, 4, 10);
                        CopticCalendar copticCalendar7 = new CopticCalendar();
                        copticCalendar7.set(i5, 4, 11);
                        CopticCalendar copticCalendar8 = new CopticCalendar();
                        copticCalendar8.set(i5, 9, 11);
                        if (isBetweenInclusive(this.mTodayCopticCalendar, copticCalendar5, copticCalendar6)) {
                            this.items.getKholagyIndexs().get(i3).setTitle("اوشية الزروع");
                            i = 10411;
                        } else if (isBetweenInclusive(this.mTodayCopticCalendar, copticCalendar7, copticCalendar8)) {
                            this.items.getKholagyIndexs().get(i3).setTitle("اوشية الاهوية والثمار");
                            i = 104111;
                        } else {
                            i = 1041;
                        }
                        this.items.getKholagyIndexs().get(i3).setId(String.valueOf(i));
                    }
                }
            } catch (Exception e2) {
                e = e2;
                exc = e;
                exc.printStackTrace();
            }
        } catch (Exception e3) {
            e = e3;
        }
    }

    private String getIdFromFloatCell(String str) {
        if (str == null || TextUtils.isEmpty(str)) {
            return "";
        }
        return ((int) Float.valueOf(str).floatValue()) + "";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void getCalendarForCurrentDay(boolean z) {
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, calendar.get(11));
        CopticCalendar copticCalendar = new CopticCalendar();
        if (z && calendar.get(11) >= 17) {
            Calendar calendar2 = Calendar.getInstance();
            calendar2.set(11, calendar.get(11));
            CopticCalendar copticCalendar2 = new CopticCalendar();
            calendar2.set(6, calendar2.get(6) + 1);
            copticCalendar2.set(6, copticCalendar2.get(6) + 1);
            this.mTodayCopticCalendar = copticCalendar2;
            return;
        }
        this.mTodayCopticCalendar = copticCalendar;
    }

    private void readExcelFile(String str, Context context, String str2, boolean z, boolean z2) {
        InputStream inputStreamOpen;
        khloagyContentItem khloagycontentitem;
        try {
            this.kholagyContentLa7n = new KholagyContentLa7n();
            ArrayList<khloagyContentItem> arrayList = new ArrayList<>();
            khloagyContentItem khloagycontentitem2 = new khloagyContentItem();
            if (z2) {
                inputStreamOpen = context.getAssets().open("psalmodySanawy/" + str2);
            } else {
                inputStreamOpen = context.getAssets().open("kholagy/baker/" + str2);
            }
            HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(inputStreamOpen)).getSheetAt(0);
            this.foundCoptic = false;
            this.foundArabicCoptic = false;
            this.foundArabic = false;
            this.foundEnglish = false;
            Iterator<Row> itRowIterator = sheetAt.rowIterator();
            while (itRowIterator.hasNext()) {
                Iterator<Cell> itCellIterator = ((HSSFRow) itRowIterator.next()).cellIterator();
                boolean z3 = false;
                while (itCellIterator.hasNext()) {
                    HSSFCell hSSFCell = (HSSFCell) itCellIterator.next();
                    String strDecodeText = app.decodeText(this, "orsozoxi".getBytes(), hSSFCell.toString());
                    if (hSSFCell.getColumnIndex() == this.idAndFontColumn && hSSFCell.getRowIndex() == 0 && strDecodeText.toString().length() > 1) {
                        this.kholagyContentLa7n.setNumber(strDecodeText.toString());
                    } else if (hSSFCell.getColumnIndex() == this.idAndFontColumn && hSSFCell.getRowIndex() == 1) {
                        String string = strDecodeText.toString();
                        if (string.equals(null) || string.equals("")) {
                            this.kholagyContentLa7n.setFontID("");
                        } else {
                            this.kholagyContentLa7n.setFontID(string);
                        }
                    } else if (hSSFCell.getColumnIndex() == this.titleColumn && hSSFCell.getRowIndex() == 0 && strDecodeText.toString().length() > 1) {
                        this.kholagyContentLa7n.setTitle(strDecodeText.toString());
                    } else {
                        if (hSSFCell.getColumnIndex() == this.subTitleColumn && strDecodeText.toString().length() > 1) {
                            khloagycontentitem2.setTitleOrComment(true);
                            khloagycontentitem2.setTitleOrComment(strDecodeText.toString());
                            arrayList.add(khloagycontentitem2);
                            khloagycontentitem = new khloagyContentItem();
                        } else if (hSSFCell.getColumnIndex() == this.subTitleColumn && strDecodeText.toString().length() > 1) {
                            khloagycontentitem2.setTitleOrComment(true);
                            khloagycontentitem2.setTitleOrComment(strDecodeText.toString());
                            arrayList.add(khloagycontentitem2);
                            khloagycontentitem = new khloagyContentItem();
                        } else if (hSSFCell.getColumnIndex() == this.subTitleSaryColumn && strDecodeText.toString().length() > 1) {
                            khloagycontentitem2.setTitleOrComment(true);
                            khloagycontentitem2.setTitleOrComment(strDecodeText.toString());
                            khloagycontentitem2.setSary(true);
                            arrayList.add(khloagycontentitem2);
                            khloagycontentitem = new khloagyContentItem();
                        } else {
                            if (hSSFCell.getColumnIndex() == this.arabicColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem2.setArabicFound(true);
                                khloagycontentitem2.setTitleOrComment(false);
                                khloagycontentitem2.setSary(false);
                                khloagycontentitem2.setArabicText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.arabicCopticColumn && strDecodeText.toString().length() > 1) {
                                Log.d("orso", "path:-" + strDecodeText.toString());
                                khloagycontentitem2.setArabicCopticFound(true);
                                khloagycontentitem2.setTitleOrComment(false);
                                khloagycontentitem2.setSary(false);
                                khloagycontentitem2.setArabicCopticText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.coptiColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem2.setCopticFound(true);
                                khloagycontentitem2.setTitleOrComment(false);
                                khloagycontentitem2.setSary(false);
                                khloagycontentitem2.setCopticText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.arabicSaryColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem2.setArabicFound(true);
                                khloagycontentitem2.setTitleOrComment(false);
                                khloagycontentitem2.setSary(true);
                                khloagycontentitem2.setArabicText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.arabicCopticSaryColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem2.setArabicCopticFound(true);
                                khloagycontentitem2.setTitleOrComment(false);
                                khloagycontentitem2.setSary(true);
                                khloagycontentitem2.setArabicCopticText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.coptiSaryColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem2.setCopticFound(true);
                                khloagycontentitem2.setTitleOrComment(false);
                                khloagycontentitem2.setSary(true);
                                khloagycontentitem2.setCopticText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.englishColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem2.setEnglishFound(true);
                                khloagycontentitem2.setTitleOrComment(false);
                                khloagycontentitem2.setSary(false);
                                khloagycontentitem2.setEnglishText(strDecodeText.toString());
                            }
                            z3 = true;
                        }
                        khloagycontentitem2 = khloagycontentitem;
                    }
                }
                if (z3) {
                    arrayList.add(khloagycontentitem2);
                    khloagycontentitem2 = new khloagyContentItem();
                }
            }
            this.kholagyContentLa7n.setContent(arrayList);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void readExcelGroupOfFiles(Context context, ArrayList<kholagyIndexItem> arrayList) {
        try {
            this.kholagyContentLa7n = new KholagyContentLa7n();
            ArrayList<khloagyContentItem> arrayList2 = new ArrayList<>();
            khloagyContentItem khloagycontentitem = new khloagyContentItem();
            for (int i = 0; i < arrayList.size(); i++) {
                String id = arrayList.get(i).getId();
                HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(context.getAssets().open("kholagy/baker/" + id + ".xls"))).getSheetAt(0);
                this.foundCoptic = false;
                this.foundArabicCoptic = false;
                this.foundArabic = false;
                this.foundEnglish = false;
                Iterator<Row> itRowIterator = sheetAt.rowIterator();
                while (itRowIterator.hasNext()) {
                    Iterator<Cell> itCellIterator = ((HSSFRow) itRowIterator.next()).cellIterator();
                    boolean z = false;
                    while (itCellIterator.hasNext()) {
                        HSSFCell hSSFCell = (HSSFCell) itCellIterator.next();
                        String strDecodeText = app.decodeText(this, "orsozoxi".getBytes(), hSSFCell.toString());
                        if (hSSFCell.getColumnIndex() == this.idAndFontColumn && hSSFCell.getRowIndex() == 0 && strDecodeText.toString().length() > 1) {
                            this.kholagyContentLa7n.setNumber(strDecodeText.toString());
                        }
                        if (hSSFCell.getColumnIndex() == this.titleColumn && hSSFCell.getRowIndex() == 0 && strDecodeText.toString().length() > 1) {
                            this.kholagyContentLa7n.setTitle(strDecodeText.toString());
                        } else if (hSSFCell.getColumnIndex() == this.subTitleColumn && strDecodeText.toString().length() > 1) {
                            khloagycontentitem.setTitleOrComment(true);
                            khloagycontentitem.setTitleOrComment(strDecodeText.toString());
                            arrayList2.add(khloagycontentitem);
                            khloagycontentitem = new khloagyContentItem();
                        } else if (hSSFCell.getColumnIndex() == this.subTitleColumn && strDecodeText.toString().length() > 1) {
                            khloagycontentitem.setTitleOrComment(true);
                            khloagycontentitem.setTitleOrComment(strDecodeText.toString());
                            arrayList2.add(khloagycontentitem);
                            khloagycontentitem = new khloagyContentItem();
                        } else if (hSSFCell.getColumnIndex() == this.subTitleSaryColumn && strDecodeText.toString().length() > 1) {
                            khloagycontentitem.setTitleOrComment(true);
                            khloagycontentitem.setTitleOrComment(strDecodeText.toString());
                            khloagycontentitem.setSary(true);
                            arrayList2.add(khloagycontentitem);
                            khloagycontentitem = new khloagyContentItem();
                        } else {
                            if (hSSFCell.getColumnIndex() == this.arabicColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem.setArabicFound(true);
                                khloagycontentitem.setTitleOrComment(false);
                                khloagycontentitem.setSary(false);
                                khloagycontentitem.setArabicText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.arabicCopticColumn && strDecodeText.toString().length() > 1) {
                                Log.d("orso", "path:-" + strDecodeText.toString());
                                khloagycontentitem.setArabicCopticFound(true);
                                khloagycontentitem.setTitleOrComment(false);
                                khloagycontentitem.setSary(false);
                                khloagycontentitem.setArabicCopticText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.coptiColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem.setCopticFound(true);
                                khloagycontentitem.setTitleOrComment(false);
                                khloagycontentitem.setSary(false);
                                khloagycontentitem.setCopticText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.arabicSaryColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem.setArabicFound(true);
                                khloagycontentitem.setTitleOrComment(false);
                                khloagycontentitem.setSary(true);
                                khloagycontentitem.setArabicText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.arabicCopticSaryColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem.setArabicCopticFound(true);
                                khloagycontentitem.setTitleOrComment(false);
                                khloagycontentitem.setSary(true);
                                khloagycontentitem.setArabicCopticText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.coptiSaryColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem.setCopticFound(true);
                                khloagycontentitem.setTitleOrComment(false);
                                khloagycontentitem.setSary(true);
                                khloagycontentitem.setCopticText(strDecodeText.toString());
                            } else if (hSSFCell.getColumnIndex() == this.englishColumn && strDecodeText.toString().length() > 1) {
                                khloagycontentitem.setEnglishFound(true);
                                khloagycontentitem.setTitleOrComment(false);
                                khloagycontentitem.setSary(false);
                                khloagycontentitem.setEnglishText(strDecodeText.toString());
                            }
                            z = true;
                        }
                    }
                    if (z) {
                        arrayList2.add(khloagycontentitem);
                        khloagycontentitem = new khloagyContentItem();
                    }
                }
            }
            this.kholagyContentLa7n.setContent(arrayList2);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        GestureDetector gestureDetector = this.gestureDetector2;
        if (gestureDetector == null || !gestureDetector.onTouchEvent(motionEvent)) {
            return super.dispatchTouchEvent(motionEvent);
        }
        return true;
    }

    private class SwipeDetector extends GestureDetector.SimpleOnGestureListener {
        private SwipeDetector() {
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
            if (motionEvent != null && motionEvent2 != null) {
                float x = motionEvent2.getX() - motionEvent.getX();
                float y = motionEvent2.getY() - motionEvent.getY();
                if (Math.abs(y) > Math.abs(x) || Math.abs(x) < Math.abs(y) * 2.5f || Math.abs(motionEvent.getY() - motionEvent2.getY()) > 250.0f) {
                    return false;
                }
                if (motionEvent.getX() - motionEvent2.getX() > 250.0f && Math.abs(f) > 500.0f) {
                    Log.d("log", "left");
                    if (MainActivity_kholagy_baker.this.spinner.getSelectedItemPosition() > 0 && MainActivity_kholagy_baker.this.spinner.getCount() >= 1) {
                        MainActivity_kholagy_baker.this.spinner.setSelection(MainActivity_kholagy_baker.this.spinner.getSelectedItemPosition() - 1);
                    }
                    return true;
                }
                if (motionEvent2.getX() - motionEvent.getX() > 250.0f && Math.abs(f) > 500.0f) {
                    Log.d("log", "right");
                    if (MainActivity_kholagy_baker.this.spinner.getSelectedItemPosition() < MainActivity_kholagy_baker.this.spinner.getCount() - 1 && MainActivity_kholagy_baker.this.spinner.getCount() > 1) {
                        MainActivity_kholagy_baker.this.spinner.setSelection(MainActivity_kholagy_baker.this.spinner.getSelectedItemPosition() + 1);
                    }
                    return true;
                }
            }
            return false;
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

    /* JADX INFO: renamed from: com.app.orsozoxi.MainActivity_kholagy_baker$9, reason: invalid class name */
    class AnonymousClass9 implements DatePickerDialog.OnDateSetListener {
        AnonymousClass9() {
        }

        @Override // android.app.DatePickerDialog.OnDateSetListener
        public void onDateSet(DatePicker datePicker, int i, int i2, int i3) {
            MainActivity_kholagy_baker.this.yearr = i;
            MainActivity_kholagy_baker.this.monthh = i2;
            MainActivity_kholagy_baker.this.dayy = i3;
            Calendar calendar = Calendar.getInstance();
            calendar.set(11, calendar.get(11));
            final Calendar calendar2 = Calendar.getInstance();
            calendar2.set(5, MainActivity_kholagy_baker.this.dayy);
            calendar2.set(2, MainActivity_kholagy_baker.this.monthh);
            calendar2.set(1, MainActivity_kholagy_baker.this.yearr);
            calendar2.set(11, calendar.get(11));
            calendar2.set(12, calendar.get(12));
            calendar2.set(13, calendar.get(13));
            int iIntValue = Integer.valueOf(((calendar2.getTimeInMillis() - calendar.getTimeInMillis()) / 86400000) + "").intValue();
            final CopticCalendar copticCalendar = new CopticCalendar();
            System.out.println("dayssdayy" + MainActivity_kholagy_baker.this.dayy);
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
            MainActivity_kholagy_baker mainActivity_kholagy_baker = MainActivity_kholagy_baker.this;
            mainActivity_kholagy_baker.loadingDialog = ApplicationDialogs.showLoadingDialog(mainActivity_kholagy_baker, mainActivity_kholagy_baker.getString(R.string.plz_wait));
            Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return this.f$0.m7296lambda$onDateSet$0$comapporsozoxiMainActivity_kholagy_baker$9(copticCalendar, calendar2);
                }
            }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.MainActivity_kholagy_baker$9$$ExternalSyntheticLambda1
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) throws Exception {
                    this.f$0.m7297lambda$onDateSet$1$comapporsozoxiMainActivity_kholagy_baker$9((Boolean) obj);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onDateSet$0$com-app-orsozoxi-MainActivity_kholagy_baker$9, reason: not valid java name */
        /* synthetic */ Boolean m7296lambda$onDateSet$0$comapporsozoxiMainActivity_kholagy_baker$9(CopticCalendar copticCalendar, Calendar calendar) throws Exception {
            MainActivity_kholagy_baker.this.kholagyContentLa7n = new KholagyContentLa7n();
            MainActivity_kholagy_baker.this.kat.resetFortTestinfBakerOnly();
            MainActivity_kholagy_baker.this.kat.calculateEvents(copticCalendar.get(5), copticCalendar.get(2), copticCalendar.get(1), calendar.get(5), calendar.get(2), calendar.get(1), MainActivity_kholagy_baker.this.dayOfWeek(calendar.get(7)));
            MainActivity_kholagy_baker.this.mBakerAshyaReaders.calculateEvents(copticCalendar.get(5), copticCalendar.get(2), copticCalendar.get(1), calendar.get(5), calendar.get(2), calendar.get(1), MainActivity_kholagy_baker.this.dayOfWeek(calendar.get(7)));
            MainActivity_kholagy_baker.this.getCalendarForCurrentDay(true);
            Log.d("orso", "Eiiiiiiiiiiid=" + MainActivity_kholagy_baker.this.mBakerAshyaReaders.eidName);
            MainActivity_kholagy_baker mainActivity_kholagy_baker = MainActivity_kholagy_baker.this;
            mainActivity_kholagy_baker.getSelectedPsalmodyForDay(mainActivity_kholagy_baker.getApplicationContext());
            MainActivity_kholagy_baker.this.mTodayCopticCalendar = copticCalendar;
            Log.d("orso", "Eiiiiiiiiiiid=" + MainActivity_kholagy_baker.this.mBakerAshyaReaders.eidName);
            MainActivity_kholagy_baker mainActivity_kholagy_baker2 = MainActivity_kholagy_baker.this;
            mainActivity_kholagy_baker2.getSelectedPsalmodyForDay(mainActivity_kholagy_baker2.getApplicationContext());
            System.out.println("monthh" + MainActivity_kholagy_baker.this.monthh);
            return false;
        }

        /* JADX INFO: renamed from: lambda$onDateSet$1$com-app-orsozoxi-MainActivity_kholagy_baker$9, reason: not valid java name */
        /* synthetic */ void m7297lambda$onDateSet$1$comapporsozoxiMainActivity_kholagy_baker$9(Boolean bool) throws Exception {
            ApplicationDialogs.dismissLoadingDialog(MainActivity_kholagy_baker.this.loadingDialog);
            MainActivity_kholagy_baker mainActivity_kholagy_baker = MainActivity_kholagy_baker.this;
            mainActivity_kholagy_baker.setSpinner(mainActivity_kholagy_baker.items);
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
}
