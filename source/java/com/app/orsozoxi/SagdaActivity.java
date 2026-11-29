package com.app.orsozoxi;

import android.app.ProgressDialog;
import android.content.Context;
import android.graphics.Typeface;
import android.os.Bundle;
import android.util.Log;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ExpandableListView;
import android.widget.ListAdapter;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.Toast;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Adapters.KholagAdapter;
import com.app.orsozoxi.KholgayBeans.ApplicationDialogs;
import com.app.orsozoxi.KholgayBeans.KholagyAllow;
import com.app.orsozoxi.KholgayBeans.KholagyContentLa7n;
import com.app.orsozoxi.KholgayBeans.khloagyContentItem;
import com.app.orsozoxi.KholgayBeans.kholagyIndexItem;
import com.app.orsozoxi.KholgayBeans.kholagyItem;
import com.app.orsozoxi.Views.NonScrollListView;
import com.hieupt.android.standalonescrollbar.ViewExtensionsKt;
import com.navdrawer.SimpleSideDrawer;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.schedulers.Schedulers;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Callable;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.poifs.filesystem.POIFSFileSystem;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class SagdaActivity extends BaseActivity {
    private static final int SWIPE_MAX_OFF_PATH = 250;
    private static final int SWIPE_MIN_DISTANCE = 250;
    private static final int SWIPE_THRESHOLD_VELOCITY = 500;
    private static boolean araCopAva = true;
    private static boolean arabicAva = true;
    private static boolean copAva = true;
    ArrayAdapter<String> adapterglav;
    private CheckBox arabicBox;
    private CheckBox arabicCopticBox;
    private CheckBox copticBox;
    private Typeface faceltr;
    private boolean foundArabic;
    private boolean foundArabicCoptic;
    private boolean foundCoptic;
    private boolean foundEnglish;
    private GestureDetector gestureDetector2;
    private kholagyItem items;
    private KholagAdapter kholagAdapter;
    private KholagyContentLa7n kholagyContentLa7n;
    private NonScrollListView listViewFootballLegend;
    private ProgressDialog loadingDialog;
    Spinner spinner;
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
    private boolean katamarasExcelSpecialData = false;
    private boolean isSanaksar = false;
    String xmlString = "";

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
                    if (SagdaActivity.this.spinner.getSelectedItemPosition() > 0 && SagdaActivity.this.spinner.getCount() >= 1) {
                        SagdaActivity.this.spinner.setSelection(SagdaActivity.this.spinner.getSelectedItemPosition() - 1);
                    }
                    return true;
                }
                if (motionEvent2.getX() - motionEvent.getX() > 250.0f && Math.abs(f) > 500.0f) {
                    Log.d("log", "right");
                    if (SagdaActivity.this.spinner.getSelectedItemPosition() < SagdaActivity.this.spinner.getCount() - 1 && SagdaActivity.this.spinner.getCount() > 1) {
                        SagdaActivity.this.spinner.setSelection(SagdaActivity.this.spinner.getSelectedItemPosition() + 1);
                    }
                    return true;
                }
            }
            return false;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void init() {
        this.loadingDialog = ApplicationDialogs.showLoadingDialog(this, getString(R.string.plz_wait));
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.SagdaActivity$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m1628lambda$init$0$comapporsozoxiSagdaActivity();
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.SagdaActivity$$ExternalSyntheticLambda1
            public final void accept(Object obj) throws Exception {
                this.f$0.m1629lambda$init$1$comapporsozoxiSagdaActivity((Boolean) obj);
            }
        });
    }

    private boolean listAssetFiles(String str, String str2) {
        try {
            String[] list = getAssets().list(str);
            if (list.length > 0) {
                boolean z = false;
                for (String str3 : list) {
                    if (str3.equals(str2)) {
                        z = true;
                    }
                }
                return z;
            }
        } catch (IOException unused) {
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void readExcelFile(String str, Context context, String str2, boolean z) {
        try {
            this.kholagyContentLa7n = new KholagyContentLa7n();
            ArrayList<khloagyContentItem> arrayList = new ArrayList<>();
            khloagyContentItem khloagycontentitem = new khloagyContentItem();
            HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(context.getAssets().open("sagda/" + str2))).getSheetAt(0);
            this.foundCoptic = false;
            this.foundArabicCoptic = false;
            this.foundArabic = false;
            Iterator itRowIterator = sheetAt.rowIterator();
            while (itRowIterator.hasNext()) {
                Iterator itCellIterator = ((HSSFRow) itRowIterator.next()).cellIterator();
                boolean z2 = false;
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
                    } else if (hSSFCell.getColumnIndex() == this.subTitleColumn && strDecodeText.toString().length() > 1) {
                        khloagycontentitem.setTitleOrComment(true);
                        khloagycontentitem.setTitleOrComment(strDecodeText.toString());
                        arrayList.add(khloagycontentitem);
                        khloagycontentitem = new khloagyContentItem();
                    } else if (hSSFCell.getColumnIndex() == this.subTitleColumn && strDecodeText.toString().length() > 1) {
                        khloagycontentitem.setTitleOrComment(true);
                        khloagycontentitem.setTitleOrComment(strDecodeText.toString());
                        arrayList.add(khloagycontentitem);
                        khloagycontentitem = new khloagyContentItem();
                    } else if (hSSFCell.getColumnIndex() != this.subTitleSaryColumn || strDecodeText.toString().length() <= 1) {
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
                        }
                        z2 = true;
                    } else {
                        khloagycontentitem.setTitleOrComment(true);
                        khloagycontentitem.setTitleOrComment(strDecodeText.toString());
                        khloagycontentitem.setSary(true);
                        arrayList.add(khloagycontentitem);
                        khloagycontentitem = new khloagyContentItem();
                    }
                }
                if (z2) {
                    arrayList.add(khloagycontentitem);
                    khloagycontentitem = new khloagyContentItem();
                }
            }
            this.kholagyContentLa7n.setContent(arrayList);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void readExcelFileType(Context context) {
        try {
            HSSFSheet sheetAt = new HSSFWorkbook(new POIFSFileSystem(context.getAssets().open(this.typePath))).getSheetAt(0);
            this.items = new kholagyItem();
            ArrayList<kholagyIndexItem> arrayList = new ArrayList<>();
            new kholagyIndexItem();
            Iterator itRowIterator = sheetAt.rowIterator();
            while (itRowIterator.hasNext()) {
                kholagyIndexItem kholagyindexitem = new kholagyIndexItem();
                Iterator itCellIterator = ((HSSFRow) itRowIterator.next()).cellIterator();
                boolean z = false;
                while (itCellIterator.hasNext()) {
                    HSSFCell hSSFCell = (HSSFCell) itCellIterator.next();
                    Log.d("tag", "Columnndex" + hSSFCell.getColumnIndex() + "Cell Value: " + hSSFCell.toString());
                    String strDecodeText = app.decodeText(this, "orsozoxi".getBytes(), hSSFCell.toString());
                    if (hSSFCell.getColumnIndex() == this.idAndFontColumn && strDecodeText.toString().length() > 1) {
                        kholagyindexitem.setId(strDecodeText.toString());
                    } else if (hSSFCell.getColumnIndex() == this.titleColumn && strDecodeText.toString().length() > 1) {
                        kholagyindexitem.setTitle(strDecodeText.toString());
                    }
                    z = true;
                }
                if (z) {
                    arrayList.add(kholagyindexitem);
                }
            }
            this.items.setKholagyIndexs(arrayList);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public void testAsynch() {
        this.xmlString = "";
        this.loadingDialog = ApplicationDialogs.showLoadingDialog(this, getString(R.string.plz_wait));
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.SagdaActivity$$ExternalSyntheticLambda2
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m1630lambda$testAsynch$2$comapporsozoxiSagdaActivity();
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.SagdaActivity$$ExternalSyntheticLambda3
            public final void accept(Object obj) throws Exception {
                this.f$0.m1631lambda$testAsynch$3$comapporsozoxiSagdaActivity((Boolean) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0, types: [android.content.Context, com.app.orsozoxi.SagdaActivity] */
    /* JADX WARN: Type inference failed for: r3v2, types: [android.content.Context, com.app.orsozoxi.SagdaActivity] */
    public void update() {
        boolean z;
        SagdaActivity sagdaActivity;
        if (this.arabicCopticBox.isEnabled()) {
            z = false;
        } else {
            araCopAva = false;
            z = true;
        }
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
            ?? r3 = this;
            r3.kholagAdapter = new KholagAdapter(r3, null, arrayList, arabicAva, copAva, araCopAva, false, false, false, false);
            sagdaActivity = r3;
        } else {
            ?? r4 = this;
            r4.kholagAdapter = new KholagAdapter(r4, this.kholagyContentLa7n.getFontID(), arrayList, arabicAva, copAva, araCopAva, false, false, false, false);
            sagdaActivity = r4;
        }
        sagdaActivity.listViewFootballLegend.setAdapter((ListAdapter) sagdaActivity.kholagAdapter);
        if (z) {
            araCopAva = z;
        }
    }

    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        GestureDetector gestureDetector = this.gestureDetector2;
        if (gestureDetector == null || !gestureDetector.onTouchEvent(motionEvent)) {
            return super.dispatchTouchEvent(motionEvent);
        }
        return true;
    }

    /* JADX INFO: renamed from: lambda$init$0$com-app-orsozoxi-SagdaActivity, reason: not valid java name */
    /* synthetic */ Boolean m1628lambda$init$0$comapporsozoxiSagdaActivity() throws Exception {
        readExcelFileType(getApplicationContext());
        return false;
    }

    /* JADX INFO: renamed from: lambda$init$1$com-app-orsozoxi-SagdaActivity, reason: not valid java name */
    /* synthetic */ void m1629lambda$init$1$comapporsozoxiSagdaActivity(Boolean bool) throws Exception {
        ApplicationDialogs.dismissLoadingDialog(this.loadingDialog);
        setSpinner(this.items);
        if (app.getKholagyConvert() != null) {
            for (int i = 0; i < this.items.getKholagyIndexs().size(); i++) {
                if ((this.items.getKholagyIndexs().get(i).getId().substring(0, 4) + ".xls").equals(app.getKholagyConvert().getFilename())) {
                    this.spinner.setSelection(i);
                    break;
                }
            }
            app.setKholagyConvert(null);
        }
    }

    /* JADX INFO: renamed from: lambda$testAsynch$2$com-app-orsozoxi-SagdaActivity, reason: not valid java name */
    /* synthetic */ Boolean m1630lambda$testAsynch$2$comapporsozoxiSagdaActivity() throws Exception {
        readData();
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: lambda$testAsynch$3$com-app-orsozoxi-SagdaActivity, reason: not valid java name */
    /* synthetic */ void m1631lambda$testAsynch$3$comapporsozoxiSagdaActivity(Boolean bool) throws Exception {
        int i = 0;
        findViewById(R.id.v_nested).scrollTo(0, 0);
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
                KholagAdapter kholagAdapter2 = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), this.kholagyContentLa7n.getContent(), true, true, true, true, this.specialData, this.isSanaksar, this.katamarasExcelSpecialData);
                this.kholagAdapter = kholagAdapter2;
                this.listViewFootballLegend.setAdapter((ListAdapter) kholagAdapter2);
            } else {
                KholagAdapter kholagAdapter3 = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), this.kholagyContentLa7n.getContent(), true, true, true, true, this.specialData, this.isSanaksar, this.katamarasExcelSpecialData);
                this.kholagAdapter = kholagAdapter3;
                this.listViewFootballLegend.setAdapter((ListAdapter) kholagAdapter3);
            }
            ApplicationDialogs.dismissLoadingDialog(this.loadingDialog);
            return;
        }
        this.spinner.getSelectedItemPosition();
        KholagyContentLa7n kholagyContentLa7n2 = this.kholagyContentLa7n;
        if (kholagyContentLa7n2 == null || kholagyContentLa7n2.getContent() == null || this.kholagyContentLa7n.getContent().size() <= 0) {
            ArrayList<khloagyContentItem> arrayList2 = new ArrayList<>();
            khloagyContentItem khloagycontentitem2 = new khloagyContentItem();
            khloagycontentitem2.setTitleOrComment(true);
            khloagycontentitem2.setTitleOrComment("");
            arrayList2.add(khloagycontentitem2);
            this.kholagyContentLa7n.setContent(arrayList2);
            ArrayList arrayList3 = new ArrayList();
            while (i < this.kholagyContentLa7n.getContent().size()) {
                if (!this.kholagyContentLa7n.getContent().get(i).isSary()) {
                    arrayList3.add(this.kholagyContentLa7n.getContent().get(i));
                }
                i++;
            }
            KholagAdapter kholagAdapter4 = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), arrayList3, arabicAva, copAva, araCopAva, false, false, false, false);
            this.kholagAdapter = kholagAdapter4;
            this.listViewFootballLegend.setAdapter((ListAdapter) kholagAdapter4);
        } else {
            ArrayList arrayList4 = new ArrayList();
            while (i < this.kholagyContentLa7n.getContent().size()) {
                if (!this.kholagyContentLa7n.getContent().get(i).isSary()) {
                    arrayList4.add(this.kholagyContentLa7n.getContent().get(i));
                }
                i++;
            }
            KholagAdapter kholagAdapter5 = new KholagAdapter(this, this.kholagyContentLa7n.getFontID(), arrayList4, arabicAva, copAva, araCopAva, false, false, false, false);
            this.kholagAdapter = kholagAdapter5;
            this.listViewFootballLegend.setAdapter((ListAdapter) kholagAdapter5);
        }
        ApplicationDialogs.dismissLoadingDialog(this.loadingDialog);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().addFlags(128);
        setContentView(R.layout.activity_sagda);
        this.type = getIntent().getStringExtra("type");
        findViewById(R.id.toolbar_layout).setTitle(getString(R.string.sagda_prays));
        this.gestureDetector2 = new GestureDetector(new SwipeDetector());
        ViewExtensionsKt.attachTo(findViewById(R.id.scrollbar), findViewById(R.id.v_nested));
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.SagdaActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        if ("tasbeha".equals(this.type)) {
            this.typePath = "sagda/tasbeha.xls";
        } else if ("first".equals(this.type)) {
            this.typePath = "sagda/first.xls";
        } else if ("second".equals(this.type)) {
            this.typePath = "sagda/second.xls";
        } else if ("third".equals(this.type)) {
            this.typePath = "sagda/third.xls";
        } else if ("third_masr".equals(this.type)) {
            this.typePath = "sagda/third_masr.xls";
        }
        KholagyAllow.setAllowSary(false);
        this.spinner = (Spinner) findViewById(R.id.spinner11);
        NonScrollListView nonScrollListView = (NonScrollListView) findViewById(R.id.liss1);
        this.listViewFootballLegend = nonScrollListView;
        nonScrollListView.setDivider(null);
        this.listViewFootballLegend.setClickable(false);
        this.gestureDetector2 = new GestureDetector(new SwipeDetector());
        init();
        this.spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.app.orsozoxi.SagdaActivity.2
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                SagdaActivity.this.testAsynch();
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }
        });
        this.arabicBox = (CheckBox) findViewById(R.id.radio_arabic_kh);
        this.copticBox = (CheckBox) findViewById(R.id.radio_coptic_kh);
        this.arabicCopticBox = (CheckBox) findViewById(R.id.radio_ara_cop_kh);
        this.arabicBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.app.orsozoxi.SagdaActivity.3
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!SagdaActivity.this.foundArabicCoptic && !SagdaActivity.this.foundCoptic && !SagdaActivity.this.foundEnglish && !SagdaActivity.this.copticBox.isEnabled() && !SagdaActivity.this.arabicCopticBox.isEnabled()) {
                    boolean unused = SagdaActivity.arabicAva = true;
                    SagdaActivity.this.update();
                    return;
                }
                if (!SagdaActivity.this.arabicCopticBox.isEnabled() && !SagdaActivity.this.copticBox.isChecked()) {
                    SagdaActivity.this.arabicBox.setChecked(true);
                    return;
                }
                if (!SagdaActivity.this.copticBox.isEnabled() && !SagdaActivity.this.arabicCopticBox.isEnabled()) {
                    SagdaActivity.this.arabicBox.setChecked(true);
                    return;
                }
                if (SagdaActivity.copAva || SagdaActivity.araCopAva) {
                    boolean unused2 = SagdaActivity.arabicAva = z;
                    SagdaActivity.this.update();
                } else {
                    Toast.makeText(SagdaActivity.this.getApplicationContext(), R.string.choose_lang, 1).show();
                    SagdaActivity.this.arabicBox.setChecked(true);
                }
            }
        });
        this.copticBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.app.orsozoxi.SagdaActivity.4
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!SagdaActivity.arabicAva && !SagdaActivity.araCopAva) {
                    Toast.makeText(SagdaActivity.this.getApplicationContext(), R.string.choose_lang, 1).show();
                    SagdaActivity.this.copticBox.setChecked(true);
                } else if (!SagdaActivity.this.arabicCopticBox.isEnabled() && !SagdaActivity.this.arabicBox.isChecked()) {
                    SagdaActivity.this.copticBox.setChecked(true);
                } else {
                    boolean unused = SagdaActivity.copAva = z;
                    SagdaActivity.this.update();
                }
            }
        });
        this.arabicCopticBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.app.orsozoxi.SagdaActivity.5
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (SagdaActivity.copAva || SagdaActivity.arabicAva) {
                    boolean unused = SagdaActivity.araCopAva = z;
                    SagdaActivity.this.update();
                } else {
                    Toast.makeText(SagdaActivity.this.getApplicationContext(), R.string.choose_lang, 1).show();
                    SagdaActivity.this.arabicCopticBox.setChecked(true);
                }
            }
        });
    }

    public void readData() {
        this.isSanaksar = false;
        int selectedItemPosition = this.spinner.getSelectedItemPosition();
        this.specialData = false;
        this.katamarasExcelSpecialData = false;
        String strSubstring = this.items.getKholagyIndexs().get(selectedItemPosition).getId().substring(0, this.items.getKholagyIndexs().get(selectedItemPosition).getId().length() - 2);
        readExcelFile(strSubstring, getApplicationContext(), strSubstring + ".xls", false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void setSpinner(kholagyItem kholagyitem) {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < kholagyitem.getKholagyIndexs().size(); i++) {
            arrayList.add(kholagyitem.getKholagyIndexs().get(i).getTitle());
        }
        ArrayAdapter<String> arrayAdapter = new ArrayAdapter<>((Context) this, R.layout.spinner_item_white, (List<String>) arrayList);
        this.adapterglav = arrayAdapter;
        arrayAdapter.setDropDownViewResource(R.layout.spinner_item_black);
        this.spinner.setAdapter((SpinnerAdapter) this.adapterglav);
    }
}
