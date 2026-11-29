package com.app.orsozoxi;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.ExpandableListView;
import android.widget.RadioGroup;
import android.widget.TextView;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Beans.AlamSettings;
import com.app.orsozoxi.Beans.NewsActivition;
import com.app.orsozoxi.Others.SavePrefs;
import com.navdrawer.SimpleSideDrawer;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class NewsActivationActivity extends BaseActivity {
    private AlamSettings alamSettings;
    private NewsActivition news;

    public void cancelButtonAction(View view) {
        finish();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.news_service);
        ((TextView) findViewById(R.id.tv_header_title)).setText(R.string.receive_news);
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.NewsActivationActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        this.news = new NewsActivition();
        RadioGroup radioGroup = (RadioGroup) findViewById(R.id.radat);
        final SavePrefs savePrefs = new SavePrefs((Activity) this, (Class<?>) NewsActivition.class);
        radioGroup.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.app.orsozoxi.NewsActivationActivity.2
            @Override // android.widget.RadioGroup.OnCheckedChangeListener
            public void onCheckedChanged(RadioGroup radioGroup2, int i) {
                if (i == 2131297551) {
                    NewsActivationActivity.this.news.setNewsActivated(true);
                    savePrefs.save(NewsActivationActivity.this.news);
                } else {
                    NewsActivationActivity.this.news.setNewsActivated(false);
                    savePrefs.save(NewsActivationActivity.this.news);
                }
            }
        });
        NewsActivition newsActivition = (NewsActivition) savePrefs.load();
        if (newsActivition != null) {
            if (newsActivition.isNewsActivated()) {
                radioGroup.check(R.id.yes);
                return;
            } else {
                radioGroup.check(R.id.no);
                return;
            }
        }
        radioGroup.check(R.id.no);
        NewsActivition newsActivition2 = new NewsActivition();
        newsActivition2.setNewsActivated(false);
        savePrefs.save(newsActivition2);
    }
}
