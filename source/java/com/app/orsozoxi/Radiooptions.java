package com.app.orsozoxi;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.GestureDetector;
import android.view.View;
import android.widget.Button;
import android.widget.ExpandableListView;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Others.AlertDialogManager;
import com.app.orsozoxi.Others.ConnectionDetector;
import com.app.orsozoxi.Others.checksim;
import com.navdrawer.SimpleSideDrawer;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class Radiooptions extends BaseActivity {
    ConnectionDetector cd;
    private GestureDetector gestureDetector;
    Boolean isInternetPresent = false;

    public boolean checkinternet() {
        ConnectionDetector connectionDetector = new ConnectionDetector(getApplicationContext());
        this.cd = connectionDetector;
        Boolean boolValueOf = Boolean.valueOf(connectionDetector.isConnectingToInternet());
        this.isInternetPresent = boolValueOf;
        return boolValueOf.booleanValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_followus);
        getWindow().addFlags(128);
        new checksim();
        getWindow().setBackgroundDrawableResource(R.drawable.background);
        ((TextView) findViewById(R.id.tv_header_title)).setText(R.string.radio_orso);
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Radiooptions.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        findViewById(R.id.btn_orders).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Radiooptions.2
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference failed for: r0v0, types: [android.content.Context, com.app.orsozoxi.Radiooptions] */
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (Radiooptions.this.checkinternet()) {
                    Intent intent = new Intent((Context) Radiooptions.this, (Class<?>) SendEmailActivity.class);
                    intent.putExtra(NotificationCompat.CATEGORY_EMAIL, "radio@orsozoxi.net");
                    intent.putExtra("preact", "المقترحات");
                    Radiooptions.this.startActivity(intent);
                    return;
                }
                if (Radiooptions.this.checkinternet()) {
                    return;
                }
                AlertDialogManager alertDialogManager = new AlertDialogManager();
                ?? r0 = Radiooptions.this;
                alertDialogManager.showAlertDialog(r0, "No Internet Connection", r0.getString(R.string.connect_internet), false);
            }
        });
        findViewById(R.id.btn_list).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Radiooptions.3
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference failed for: r0v0, types: [android.content.Context, com.app.orsozoxi.Radiooptions] */
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (Radiooptions.this.checkinternet()) {
                    Radiooptions.this.startActivity(new Intent((Context) Radiooptions.this, (Class<?>) MainActivityRadio.class));
                } else {
                    if (Radiooptions.this.checkinternet()) {
                        return;
                    }
                    AlertDialogManager alertDialogManager = new AlertDialogManager();
                    ?? r0 = Radiooptions.this;
                    alertDialogManager.showAlertDialog(r0, "No Internet Connection", r0.getString(R.string.connect_internet), false);
                }
            }
        });
        findViewById(R.id.btn_times).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Radiooptions.4
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference failed for: r0v0, types: [android.content.Context, com.app.orsozoxi.Radiooptions] */
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (Radiooptions.this.checkinternet()) {
                    Intent intent = new Intent((Context) Radiooptions.this, (Class<?>) zweilawebsite.class);
                    intent.putExtra("url", "https://orsozoxi.net/radio/radio_sch.html");
                    intent.putExtra("type", "old");
                    intent.putExtra("preact", Radiooptions.this.getString(R.string.radio_program));
                    Radiooptions.this.startActivity(intent);
                    return;
                }
                if (Radiooptions.this.checkinternet()) {
                    return;
                }
                AlertDialogManager alertDialogManager = new AlertDialogManager();
                ?? r0 = Radiooptions.this;
                alertDialogManager.showAlertDialog(r0, "No Internet Connection", r0.getString(R.string.connect_internet), false);
            }
        });
    }
}
