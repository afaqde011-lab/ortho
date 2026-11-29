package com.app.orsozoxi;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.util.Log;
import android.view.GestureDetector;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.ExpandableListView;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.view.InputDeviceCompat;
import androidx.core.view.ViewCompat;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Beans.CasheFeeds;
import com.app.orsozoxi.Beans.RSSFeed;
import com.app.orsozoxi.Beans.WhiteBackgroundActivition;
import com.app.orsozoxi.Others.AlertDialogManager;
import com.app.orsozoxi.Others.ConnectionDetector;
import com.app.orsozoxi.Others.NewsFeedParserothers;
import com.app.orsozoxi.Others.SavePrefs;
import com.app.orsozoxi.Others.checksim;
import com.app.orsozoxi.Views.UrlImageView;
import com.navdrawer.SimpleSideDrawer;
import com.nostra13.universalimageloader.core.DisplayImageOptions;
import com.nostra13.universalimageloader.core.assist.ImageScaleType;
import com.nostra13.universalimageloader.core.display.RoundedBitmapDisplayer;
import com.squareup.picasso.Picasso;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Action;
import io.reactivex.functions.Consumer;
import io.reactivex.schedulers.Schedulers;
import java.io.InputStream;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class TipInWordActivity extends BaseActivity implements AdapterView.OnItemClickListener {
    private static final String TOPSTORIES = "https://www.orsozoxi.net/archives/category/media/audio_library/fr_marcos_zaky/info-in-word/feed";
    AlertDialogManager alert = new AlertDialogManager();
    ConnectionDetector cd;
    private GestureDetector gestureDetector;
    private NewsFeedParserothers mNewsFeeder;
    private RssAdapter mRssAdap;
    public List<RSSFeed> mRssFeedList;
    private ListView mRssListView;
    DisplayImageOptions options;

    private class RssAdapter extends ArrayAdapter<RSSFeed> {
        ArrayList<Integer> list;
        private List<RSSFeed> rssFeedLst;

        public RssAdapter(Context context, int i, List<RSSFeed> list) {
            super(context, i, list);
            this.list = new ArrayList<>();
            this.rssFeedLst = list;
        }

        public Drawable LoadImageFromWebOperations(String str) {
            try {
                return Drawable.createFromStream((InputStream) new URL(str).getContent(), "src name");
            } catch (Exception unused) {
                return null;
            }
        }

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            String str;
            if (view == null) {
                view = View.inflate(TipInWordActivity.this, R.layout.list_row_tips, null);
            }
            RSSFeed rSSFeed = this.rssFeedLst.get(i);
            RssHolder rssHolder = new RssHolder();
            rssHolder.description = (TextView) view.findViewById(R.id.desc10);
            rssHolder.title = (TextView) view.findViewById(R.id.site_title);
            rssHolder.pubDate = (TextView) view.findViewById(R.id.datee);
            rssHolder.src = (ImageView) view.findViewById(R.id.img12);
            new checksim();
            WhiteBackgroundActivition whiteBackgroundActivition = (WhiteBackgroundActivition) new SavePrefs((Activity) TipInWordActivity.this, (Class<?>) WhiteBackgroundActivition.class).load();
            if (whiteBackgroundActivition == null || !whiteBackgroundActivition.isWhiteBackground()) {
                rssHolder.description.setTextColor(-1);
                rssHolder.title.setTextColor(Color.parseColor("#FF6600"));
                rssHolder.pubDate.setTextColor(InputDeviceCompat.SOURCE_ANY);
            } else {
                rssHolder.description.setTextColor(ViewCompat.MEASURED_STATE_MASK);
                rssHolder.title.setTextColor(ViewCompat.MEASURED_STATE_MASK);
                rssHolder.pubDate.setTextColor(-16776961);
            }
            rssHolder.title.setText(rSSFeed.getTitle());
            rSSFeed.getPubDate().substring(0, 16);
            String[] strArrSplit = rSSFeed.getFeedburnerOrigLink().split(" ");
            if (strArrSplit.length > 10) {
                String str2 = "";
                for (int i2 = 0; i2 < 10; i2++) {
                    str2 = str2 + strArrSplit[i2] + " ";
                }
                str = str2 + "...المزيد";
            } else {
                str = "";
            }
            if (str.equals("")) {
                rssHolder.description.setVisibility(8);
            } else {
                rssHolder.description.setVisibility(0);
                rssHolder.description.setText(str);
            }
            Picasso.with(TipInWordActivity.this).load(rSSFeed.getGuid()).fit().placeholder(R.drawable.thumb_m).into(rssHolder.src);
            return view;
        }
    }

    static class RssHolder {
        TextView category;
        TextView description;
        TextView feedburner;
        TextView guid;
        TextView pubDate;
        ImageView src;
        UrlImageView thumb;
        TextView title;

        RssHolder() {
        }
    }

    private void getData(final String str) {
        findViewById(R.id.progress_smooth).setVisibility(0);
        Toast.makeText(getApplicationContext(), R.string.feeds_updating, 1).show();
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.TipInWordActivity$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m1638lambda$getData$0$comapporsozoxiTipInWordActivity(str);
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).doFinally(new Action() { // from class: com.app.orsozoxi.TipInWordActivity$$ExternalSyntheticLambda1
            public final void run() throws Exception {
                this.f$0.m1639lambda$getData$1$comapporsozoxiTipInWordActivity();
            }
        }).subscribe(new Consumer() { // from class: com.app.orsozoxi.TipInWordActivity$$ExternalSyntheticLambda2
            public final void accept(Object obj) throws Exception {
                this.f$0.m1640lambda$getData$2$comapporsozoxiTipInWordActivity((List) obj);
            }
        }, new Consumer() { // from class: com.app.orsozoxi.TipInWordActivity$$ExternalSyntheticLambda3
            public final void accept(Object obj) {
                Log.e("RSS_ERROR", "TipInWord feed loading failed", (Throwable) obj);
            }
        });
    }

    public boolean checkinternet() {
        ConnectionDetector connectionDetector = new ConnectionDetector(getApplicationContext());
        this.cd = connectionDetector;
        return connectionDetector.isConnectingToInternet();
    }

    /* JADX INFO: renamed from: lambda$getData$0$com-app-orsozoxi-TipInWordActivity, reason: not valid java name */
    /* synthetic */ List m1638lambda$getData$0$comapporsozoxiTipInWordActivity(String str) throws Exception {
        NewsFeedParserothers newsFeedParserothers = new NewsFeedParserothers(str);
        this.mNewsFeeder = newsFeedParserothers;
        List<RSSFeed> list = newsFeedParserothers.parse();
        return list != null ? list : new ArrayList();
    }

    /* JADX INFO: renamed from: lambda$getData$1$com-app-orsozoxi-TipInWordActivity, reason: not valid java name */
    /* synthetic */ void m1639lambda$getData$1$comapporsozoxiTipInWordActivity() throws Exception {
        findViewById(R.id.progress_smooth).setVisibility(8);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: lambda$getData$2$com-app-orsozoxi-TipInWordActivity, reason: not valid java name */
    /* synthetic */ void m1640lambda$getData$2$comapporsozoxiTipInWordActivity(List list) throws Exception {
        RssAdapter rssAdapter;
        if (!list.isEmpty() && (rssAdapter = this.mRssAdap) != null) {
            rssAdapter.clear();
        }
        this.mRssAdap = new RssAdapter(this, R.layout.rss_list_item, list);
        if (list.isEmpty()) {
            return;
        }
        this.mRssFeedList.clear();
        this.mRssFeedList.addAll(list);
        this.mRssListView.setAdapter((ListAdapter) this.mRssAdap);
        SavePrefs savePrefs = new SavePrefs((Activity) this, (Class<?>) CasheFeeds.class);
        CasheFeeds casheFeeds = (CasheFeeds) savePrefs.load();
        if (casheFeeds == null) {
            casheFeeds = new CasheFeeds();
        }
        casheFeeds.setTipInWordFeeds(list);
        savePrefs.save(casheFeeds);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_akwal);
        ((TextView) findViewById(R.id.tv_header_title)).setText(getString(R.string.tip_in_word));
        getWindow().addFlags(128);
        new checksim();
        this.options = new DisplayImageOptions.Builder().displayer(new RoundedBitmapDisplayer(5)).cacheInMemory().imageScaleType(ImageScaleType.EXACTLY).cacheOnDisc().showImageForEmptyUri(R.drawable.thumb).showImageOnFail(R.drawable.thumb).showStubImage(R.drawable.thumb).bitmapConfig(Bitmap.Config.RGB_565).build();
        WhiteBackgroundActivition whiteBackgroundActivition = (WhiteBackgroundActivition) new SavePrefs((Activity) this, (Class<?>) WhiteBackgroundActivition.class).load();
        if (whiteBackgroundActivition == null || !whiteBackgroundActivition.isWhiteBackground()) {
            getWindow().setBackgroundDrawableResource(R.drawable.background);
        }
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.TipInWordActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        try {
            this.mRssListView = (ListView) findViewById(R.id.rss_list_view);
            this.mRssFeedList = new ArrayList();
            CasheFeeds casheFeeds = (CasheFeeds) new SavePrefs((Activity) this, (Class<?>) CasheFeeds.class).load();
            if (casheFeeds != null && casheFeeds.getTipInWordFeeds() != null && casheFeeds.getTipInWordFeeds().size() > 0) {
                this.mRssAdap = new RssAdapter(this, R.layout.rss_list_item, casheFeeds.getTipInWordFeeds());
                this.mRssFeedList.addAll(casheFeeds.getTipInWordFeeds());
                this.mRssListView.setAdapter((ListAdapter) this.mRssAdap);
            }
            if (checkinternet()) {
                getData(TOPSTORIES);
            } else {
                Toast.makeText(getApplicationContext(), getString(R.string.no_internet), 1).show();
            }
            this.mRssListView.setOnItemClickListener(this);
            this.mRssListView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.app.orsozoxi.TipInWordActivity.2
                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // android.widget.AdapterView.OnItemClickListener
                public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                    Intent intent = new Intent();
                    intent.setClass(TipInWordActivity.this, TipInWordDetailsActivity.class);
                    intent.putExtra("title", TipInWordActivity.this.mRssFeedList.get(i).getTitle());
                    intent.putExtra("pubDate", TipInWordActivity.this.mRssFeedList.get(i).getPubDate());
                    intent.putExtra("feedburner", TipInWordActivity.this.mRssFeedList.get(i).getFeedburnerOrigLink());
                    intent.putExtra("guid", TipInWordActivity.this.mRssFeedList.get(i).getGuid());
                    intent.putExtra("linkk", TipInWordActivity.this.mRssFeedList.get(i).getLink());
                    intent.putExtra("category", TipInWordActivity.this.mRssFeedList.get(i).getCategory());
                    intent.putExtra("url", TipInWordActivity.TOPSTORIES);
                    TipInWordActivity.this.startActivity(intent);
                }
            });
        } catch (Exception unused) {
            Log.e("Error", "Loading exception");
        }
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
    }

    public boolean onOptionsItemSelected(MenuItem menuItem) {
        return true;
    }
}
