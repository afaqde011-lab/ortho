package com.app.orsozoxi;

import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.GestureDetector;
import android.view.View;
import android.webkit.WebView;
import android.widget.Button;
import android.widget.ExpandableListView;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.activity.OnBackPressedCallback;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationCompat;
import androidx.core.content.FileProvider;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Others.CommonUtilities;
import com.app.orsozoxi.Others.Util;
import com.app.orsozoxi.Others.checksim;
import com.bumptech.glide.load.Key;
import com.github.clans.fab.FloatingActionMenu;
import com.navdrawer.SimpleSideDrawer;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.schedulers.Schedulers;
import java.io.File;
import java.io.FileOutputStream;
import java.util.Map;
import java.util.concurrent.Callable;
import org.jsoup.Jsoup;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class Message_details extends BaseActivity implements View.OnClickListener {
    Map<String, String> actionsMap;
    private GestureDetector gestureDetector;
    String link;
    String linkDescription;
    String linkName;
    private FloatingActionMenu mHomeFloatingActionMenu;
    MediaPlayer mp;
    WebView msg;
    String picture;
    private final int MENU_ITEM_8_ACTION = 8;
    String message = "";

    public static String html2text(String str) {
        return Jsoup.parse(str).text();
    }

    private void initFloating() {
        FloatingActionMenu floatingActionMenuFindViewById = findViewById(R.id.menu_options);
        this.mHomeFloatingActionMenu = floatingActionMenuFindViewById;
        floatingActionMenuFindViewById.setIconAnimated(false);
        this.mHomeFloatingActionMenu.setClosedOnTouchOutside(true);
        this.mHomeFloatingActionMenu.setOnMenuButtonClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Message_details.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Message_details.this.mHomeFloatingActionMenu.toggle(true);
            }
        });
        findViewById(R.id.fb_copy).setOnClickListener(this);
        findViewById(R.id.fb_share_img).setOnClickListener(this);
        findViewById(R.id.fb_share).setOnClickListener(this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean isStoragePermissionGranted() {
        if (Build.VERSION.SDK_INT >= 30) {
            share();
            return true;
        }
        if (checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
            Log.v(Util.TAG, "Permission is granted");
            share();
            return true;
        }
        Log.v(Util.TAG, "Permission is revoked");
        ActivityCompat.requestPermissions(this, new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 1);
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: lambda$share$0$com-app-orsozoxi-Message_details, reason: not valid java name */
    /* synthetic */ File m1623lambda$share$0$comapporsozoxiMessage_details() throws Exception {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(findViewById(R.id.scrollView1).getWidth(), findViewById(R.id.scrollView1).getHeight(), Bitmap.Config.ARGB_8888);
        findViewById(R.id.scrollView1).draw(new Canvas(bitmapCreateBitmap));
        try {
            File file = new File(CommonUtilities.getStoragePath(this) + "/Orsozoxi");
            if (!file.exists()) {
                file.mkdirs();
            }
            File file2 = new File(file, "" + System.currentTimeMillis() + ".png");
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            bitmapCreateBitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
            fileOutputStream.flush();
            fileOutputStream.close();
            return file2;
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: lambda$share$1$com-app-orsozoxi-Message_details, reason: not valid java name */
    /* synthetic */ void m1624lambda$share$1$comapporsozoxiMessage_details(File file) throws Exception {
        if (file == null) {
            return;
        }
        Uri uriForFile = FileProvider.getUriForFile(this, getPackageName(), file);
        Intent intent = new Intent("android.intent.action.SEND");
        intent.putExtra("android.intent.extra.TEXT", getString(R.string.from_daily_msg));
        intent.setType("image/png");
        intent.setFlags(1);
        intent.putExtra("android.intent.extra.STREAM", uriForFile);
        startActivity(Intent.createChooser(intent, getString(R.string.app_name)));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.fb_copy /* 2131296669 */:
                this.mHomeFloatingActionMenu.toggle(false);
                app.copyText(this, html2text(this.message).toString());
                break;
            case R.id.fb_share /* 2131296678 */:
                this.mHomeFloatingActionMenu.toggle(false);
                app.shareText(this, html2text(this.message).toString());
                break;
            case R.id.fb_share_img /* 2131296679 */:
                this.mHomeFloatingActionMenu.toggle(false);
                isStoragePermissionGranted();
                break;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_message_details);
        ((TextView) findViewById(R.id.tv_header_title)).setText(R.string.s_daily_msg);
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) { // from class: com.app.orsozoxi.Message_details.1
            public void handleOnBackPressed() {
                if (Message_details.this.mHomeFloatingActionMenu.isOpened()) {
                    Message_details.this.mHomeFloatingActionMenu.toggle(true);
                } else {
                    setEnabled(false);
                    Message_details.this.getOnBackPressedDispatcher().onBackPressed();
                }
            }
        });
        initFloating();
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Message_details.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        Intent intent = getIntent();
        this.msg = (WebView) findViewById(R.id.tv_messages);
        getWindow().addFlags(128);
        checksim checksimVar = new checksim();
        ScrollView scrollView = (ScrollView) findViewById(R.id.scrollView1);
        int intExtra = intent.getIntExtra("type", 0);
        if (intExtra == 0) {
            scrollView.setBackgroundResource(R.drawable.saydna);
        } else if (intExtra == 1) {
            scrollView.setBackgroundResource(R.drawable.orso);
        } else if (intExtra == 2) {
            scrollView.setBackgroundResource(R.drawable.newsss);
        }
        this.message = intent.getStringExtra(NotificationCompat.CATEGORY_MESSAGE);
        this.msg.getSettings().setJavaScriptEnabled(true);
        this.msg.setBackgroundColor(0);
        this.msg.getSettings().setDefaultFontSize(Integer.valueOf(checksimVar.checkfontsize(this)).intValue());
        this.msg.loadDataWithBaseURL("", "<html><head><style type=\"text/css\">body{color: #fff; }</style></head><body>" + this.message + "</body></html>", "text/html", Key.STRING_CHARSET_NAME, "");
    }

    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (iArr[0] == 0) {
            Log.v(Util.TAG, "Permission: " + strArr[0] + "was " + iArr[0]);
            share();
        }
    }

    public void share() {
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.Message_details$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m1623lambda$share$0$comapporsozoxiMessage_details();
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.Message_details$$ExternalSyntheticLambda1
            public final void accept(Object obj) throws Exception {
                this.f$0.m1624lambda$share$1$comapporsozoxiMessage_details((File) obj);
            }
        });
    }
}
