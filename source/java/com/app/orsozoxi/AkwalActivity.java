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
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class AkwalActivity extends BaseActivity implements AdapterView.OnItemClickListener {
    private static String TOPSTORIES = "";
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
                view = View.inflate(AkwalActivity.this, R.layout.list_rowothers, null);
            }
            RSSFeed rSSFeed = this.rssFeedLst.get(i);
            RssHolder rssHolder = new RssHolder();
            rssHolder.description = (TextView) view.findViewById(R.id.desc10);
            rssHolder.title = (TextView) view.findViewById(R.id.site_title);
            rssHolder.pubDate = (TextView) view.findViewById(R.id.datee);
            rssHolder.src = (ImageView) view.findViewById(R.id.img12);
            new checksim();
            WhiteBackgroundActivition whiteBackgroundActivition = (WhiteBackgroundActivition) new SavePrefs((Activity) AkwalActivity.this, (Class<?>) WhiteBackgroundActivition.class).load();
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
            String strSubstring = rSSFeed.getPubDate().substring(0, 16);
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
            try {
                rssHolder.pubDate.setText(new SimpleDateFormat("EEE, dd MMM yyyy", new Locale("ar")).format(new SimpleDateFormat("EEE, dd MMM yyyy").parse(strSubstring)));
            } catch (ParseException unused) {
                rssHolder.pubDate.setText(strSubstring);
            }
            Picasso.with(AkwalActivity.this).load(rSSFeed.getGuid()).fit().placeholder(R.drawable.thumb_m).into(rssHolder.src);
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
        Toast.makeText(getApplicationContext(), R.string.akwal_updating, 1).show();
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.AkwalActivity$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.m1574lambda$getData$0$comapporsozoxiAkwalActivity(str);
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).doFinally(new Action() { // from class: com.app.orsozoxi.AkwalActivity$$ExternalSyntheticLambda1
            public final void run() throws Exception {
                this.f$0.m1575lambda$getData$1$comapporsozoxiAkwalActivity();
            }
        }).subscribe(new Consumer() { // from class: com.app.orsozoxi.AkwalActivity$$ExternalSyntheticLambda2
            public final void accept(Object obj) throws Exception {
                this.f$0.m1576lambda$getData$2$comapporsozoxiAkwalActivity((List) obj);
            }
        }, new Consumer() { // from class: com.app.orsozoxi.AkwalActivity$$ExternalSyntheticLambda3
            public final void accept(Object obj) {
                Log.e("RSS_ERROR", "Feed loading failed", (Throwable) obj);
            }
        });
    }

    public boolean checkinternet() {
        ConnectionDetector connectionDetector = new ConnectionDetector(getApplicationContext());
        this.cd = connectionDetector;
        return connectionDetector.isConnectingToInternet();
    }

    /* JADX INFO: renamed from: lambda$getData$0$com-app-orsozoxi-AkwalActivity, reason: not valid java name */
    /* synthetic */ List m1574lambda$getData$0$comapporsozoxiAkwalActivity(String str) throws Exception {
        NewsFeedParserothers newsFeedParserothers = new NewsFeedParserothers(str);
        this.mNewsFeeder = newsFeedParserothers;
        List<RSSFeed> list = newsFeedParserothers.parse();
        return list != null ? list : new ArrayList();
    }

    /* JADX INFO: renamed from: lambda$getData$1$com-app-orsozoxi-AkwalActivity, reason: not valid java name */
    /* synthetic */ void m1575lambda$getData$1$comapporsozoxiAkwalActivity() throws Exception {
        findViewById(R.id.progress_smooth).setVisibility(8);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: lambda$getData$2$com-app-orsozoxi-AkwalActivity, reason: not valid java name */
    /* synthetic */ void m1576lambda$getData$2$comapporsozoxiAkwalActivity(List list) throws Exception {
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
        casheFeeds.setAkwalFeeds(list);
        savePrefs.save(casheFeeds);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    protected void onCreate(Bundle bundle) {
        CasheFeeds casheFeeds;
        super.onCreate(bundle);
        setContentView(R.layout.activity_akwal);
        TextView textView = (TextView) findViewById(R.id.tv_header_title);
        String stringExtra = getIntent().getStringExtra("url");
        TOPSTORIES = stringExtra;
        if ("https://orsozoxi.net/archives/category/taks/feed".equals(stringExtra)) {
            textView.setText(getString(R.string.taks_church));
        } else if ("https://www.orsozoxi.net/archives/category/cards/feed".equals(TOPSTORIES)) {
            textView.setText(getString(R.string.eids_cards));
        } else {
            textView.setText(getString(R.string.akwal_title));
        }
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
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.AkwalActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        try {
            this.mRssListView = (ListView) findViewById(R.id.rss_list_view);
            this.mRssFeedList = new ArrayList();
            if (TOPSTORIES.equals("https://www.orsozoxi.net/archives/category/konuz/akwaal/feed") && (casheFeeds = (CasheFeeds) new SavePrefs((Activity) this, (Class<?>) CasheFeeds.class).load()) != null && casheFeeds.getAkwalFeeds() != null && casheFeeds.getAkwalFeeds().size() > 0) {
                this.mRssAdap = new RssAdapter(this, R.layout.rss_list_item, casheFeeds.getAkwalFeeds());
                this.mRssFeedList.addAll(casheFeeds.getAkwalFeeds());
                this.mRssListView.setAdapter((ListAdapter) this.mRssAdap);
            }
            if (checkinternet()) {
                getData(TOPSTORIES);
            } else {
                Toast.makeText(getApplicationContext(), getString(R.string.no_internet), 1).show();
            }
            this.mRssListView.setOnItemClickListener(this);
            this.mRssListView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.app.orsozoxi.AkwalActivity.2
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
                    if (AkwalActivity.TOPSTORIES.equals("https://www.orsozoxi.net/archives/category/cards/feed")) {
                        intent.setClass(AkwalActivity.this, AkwalDetailsActivity.class);
                    } else {
                        intent.setClass(AkwalActivity.this, AkwalDetailsActivity.class);
                    }
                    intent.putExtra("title", AkwalActivity.this.mRssFeedList.get(i).getTitle());
                    intent.putExtra("pubDate", AkwalActivity.this.mRssFeedList.get(i).getPubDate());
                    intent.putExtra("feedburner", AkwalActivity.this.mRssFeedList.get(i).getFeedburnerOrigLink());
                    intent.putExtra("guid", AkwalActivity.this.mRssFeedList.get(i).getGuid());
                    intent.putExtra("linkk", AkwalActivity.this.mRssFeedList.get(i).getLink());
                    intent.putExtra("url", AkwalActivity.TOPSTORIES);
                    AkwalActivity.this.startActivity(intent);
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
