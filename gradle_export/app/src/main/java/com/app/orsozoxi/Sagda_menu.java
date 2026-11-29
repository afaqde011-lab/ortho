package com.app.orsozoxi;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.ExpandableListView;
import android.widget.TextView;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.facebook.share.internal.ShareConstants;
import com.navdrawer.SimpleSideDrawer;

/* JADX INFO: loaded from: classes3.dex */
public class Sagda_menu extends BaseActivity {
    @Override // com.app.orsozoxi.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().addFlags(128);
        setContentView(R.layout.activity_sagda_menu);
        ((TextView) findViewById(R.id.tv_header_title)).setText(R.string.sagda_prays);
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Sagda_menu.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        findViewById(R.id.btn_tasbeha).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Sagda_menu.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent(Sagda_menu.this, (Class<?>) SagdaActivity.class);
                intent.putExtra(ShareConstants.MEDIA_TYPE, "tasbeha");
                Sagda_menu.this.startActivity(intent);
            }
        });
        findViewById(R.id.btn_first).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Sagda_menu.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent(Sagda_menu.this, (Class<?>) SagdaActivity.class);
                intent.putExtra(ShareConstants.MEDIA_TYPE, "first");
                Sagda_menu.this.startActivity(intent);
            }
        });
        findViewById(R.id.btn_second).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Sagda_menu.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent(Sagda_menu.this, (Class<?>) SagdaActivity.class);
                intent.putExtra(ShareConstants.MEDIA_TYPE, "second");
                Sagda_menu.this.startActivity(intent);
            }
        });
        findViewById(R.id.btn_third).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Sagda_menu.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent(Sagda_menu.this, (Class<?>) SagdaActivity.class);
                intent.putExtra(ShareConstants.MEDIA_TYPE, "third");
                Sagda_menu.this.startActivity(intent);
            }
        });
        findViewById(R.id.btn_third_masr).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Sagda_menu.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent(Sagda_menu.this, (Class<?>) SagdaActivity.class);
                intent.putExtra(ShareConstants.MEDIA_TYPE, "third_masr");
                Sagda_menu.this.startActivity(intent);
            }
        });
    }
}
