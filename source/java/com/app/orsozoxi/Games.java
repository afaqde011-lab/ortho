package com.app.orsozoxi;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.ExpandableListView;
import android.widget.TextView;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.navdrawer.SimpleSideDrawer;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class Games extends BaseActivity {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_games);
        ((TextView) findViewById(R.id.tv_header_title)).setText(R.string.t_games);
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Games.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        findViewById(R.id.puzzle).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Games.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Games.this.startActivity(new Intent((Context) Games.this, (Class<?>) PuzzleActivity.class));
            }
        });
        findViewById(R.id.menory).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.Games.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Games.this.startActivity(new Intent((Context) Games.this, (Class<?>) Manager.class));
            }
        });
    }
}
