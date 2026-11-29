package com.marshalchen.ultimaterecyclerview.appPaginator.v4;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.LinearLayoutManager;
import com.marshalchen.ultimaterecyclerview.R;
import com.marshalchen.ultimaterecyclerview.UltimateRecyclerView;
import com.marshalchen.ultimaterecyclerview.UltimateRecyclerviewViewHolder;
import com.marshalchen.ultimaterecyclerview.layoutmanagers.ScrollSmoothLineaerLayoutManager;
import com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter;

/* JADX INFO: loaded from: classes5.dex */
public abstract class catelogLinear<adapter extends easyRegularAdapter, binder extends UltimateRecyclerviewViewHolder> extends paginator {
    public static final String BRAND_NAME = "BrandName";
    public static String FRAGMENTTITLE = "fragment_title";
    public static String HASSAVEFILTER = "filter";
    public static final String REQUEST_TYPE = "typerequest";
    public static String SAVELOADDATA = "item_list";
    public static final String SLUG = "slug";
    public static String TAG = "catelog";
    public static String URL = "data_url";
    public UltimateRecyclerView listview_layout;
    protected LinearLayoutManager mLayoutManager;
    protected adapter madapter;

    protected abstract adapter getAdatperWithdata();

    protected int getSmoothDuration() {
        return 300;
    }

    protected abstract void loadDataInitial(adapter adapter);

    protected abstract boolean onArguments(Bundle bundle);

    protected abstract void setUltimateRecyclerViewExtra(UltimateRecyclerView ultimateRecyclerView, adapter adapter);

    @Override // androidx.fragment.app.Fragment
    public void onAttach(Activity activity) {
        super.onAttach(activity);
    }

    @Override // androidx.fragment.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(getFragmentResId(), viewGroup, false);
    }

    @Override // com.marshalchen.ultimaterecyclerview.appPaginator.v4.paginator
    protected int getUltimate_recycler_viewResId() {
        return R.id.urv_main_list;
    }

    @Override // com.marshalchen.ultimaterecyclerview.appPaginator.v4.paginator
    protected int getRefresherProgressBarId() {
        return R.id.urv_main_progress_bar;
    }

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
    protected void renderviewlayout(View view) throws Exception {
        UltimateRecyclerView ultimateRecyclerView = (UltimateRecyclerView) view.findViewById(getUltimate_recycler_viewResId());
        this.listview_layout = ultimateRecyclerView;
        ultimateRecyclerView.setHasFixedSize(true);
        this.listview_layout.setSaveEnabled(true);
        if (this.mLayoutManager == null) {
            this.mLayoutManager = new ScrollSmoothLineaerLayoutManager(view.getContext(), 1, false, getSmoothDuration());
        }
        this.listview_layout.setLayoutManager(this.mLayoutManager);
        UltimateRecyclerView ultimateRecyclerView2 = this.listview_layout;
        adapter adapter = (adapter) getAdatperWithdata();
        this.madapter = adapter;
        ultimateRecyclerView2.setAdapter(adapter);
        getProgressbar(view);
        setUltimateRecyclerViewExtra(this.listview_layout, this.madapter);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        try {
            renderviewlayout(view);
            if (getArguments() == null || !onArguments(getArguments())) {
                return;
            }
            showLoadingCircle();
            initPaginator();
            loadDataInitial(this.madapter);
        } catch (Exception e) {
            Log.d(TAG, e.getMessage());
        }
    }
}
