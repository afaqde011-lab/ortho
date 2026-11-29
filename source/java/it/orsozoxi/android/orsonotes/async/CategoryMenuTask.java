package it.orsozoxi.android.orsonotes.async;

import android.content.Context;
import android.content.Intent;
import android.os.AsyncTask;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import androidx.fragment.app.Fragment;
import de.greenrobot.event.EventBus;
import it.orsozoxi.android.orsonotes.NotesMainActivity;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.SettingsActivity;
import it.orsozoxi.android.orsonotes.async.bus.NavigationUpdatedEvent;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.models.Category;
import it.orsozoxi.android.orsonotes.models.ONStyle;
import it.orsozoxi.android.orsonotes.models.adapters.CategoryBaseAdapter;
import it.orsozoxi.android.orsonotes.models.views.NonScrollableListView;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class CategoryMenuTask extends AsyncTask<Void, Void, List<Category>> {
    private NonScrollableListView mDrawerCategoriesList;
    private NonScrollableListView mDrawerList;
    private final WeakReference<Fragment> mFragmentWeakReference;
    private final NotesMainActivity notesMainActivity;
    private View settingsView;
    private View settingsViewCat;

    public CategoryMenuTask(Fragment fragment) {
        this.mFragmentWeakReference = new WeakReference<>(fragment);
        this.notesMainActivity = fragment.getActivity();
    }

    private List<Category> buildCategoryMenu() {
        ArrayList<Category> categories = DbHelper.getInstance().getCategories();
        final View view = categories.isEmpty() ? this.settingsView : this.settingsViewCat;
        if (view == null) {
            return categories;
        }
        this.notesMainActivity.runOnUiThread(new Runnable() { // from class: it.orsozoxi.android.orsonotes.async.CategoryMenuTask$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m164xc707776b(view);
            }
        });
        return categories;
    }

    private void buildCategoryMenuClickEvent() {
        this.mDrawerCategoriesList.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: it.orsozoxi.android.orsonotes.async.CategoryMenuTask$$ExternalSyntheticLambda0
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                this.f$0.m165x1402dbd7(adapterView, view, i, j);
            }
        });
    }

    private void buildCategoryMenuLongClickEvent() {
        this.mDrawerCategoriesList.setOnItemLongClickListener(new AdapterView.OnItemLongClickListener() { // from class: it.orsozoxi.android.orsonotes.async.CategoryMenuTask$$ExternalSyntheticLambda3
            @Override // android.widget.AdapterView.OnItemLongClickListener
            public final boolean onItemLongClick(AdapterView adapterView, View view, int i, long j) {
                return this.f$0.m166x512dd1c(adapterView, view, i, j);
            }
        });
    }

    private boolean isAlive() {
        return (this.mFragmentWeakReference.get() == null || !this.mFragmentWeakReference.get().isAdded() || this.mFragmentWeakReference.get().getActivity() == null || this.mFragmentWeakReference.get().getActivity().isFinishing()) ? false : true;
    }

    private void setWidgetVisibility(View view, boolean z) {
        if (view != null) {
            view.setVisibility(z ? 0 : 8);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    public List<Category> doInBackground(Void... voidArr) {
        if (isAlive()) {
            return buildCategoryMenu();
        }
        cancel(true);
        return Collections.EMPTY_LIST;
    }

    /* JADX INFO: renamed from: lambda$buildCategoryMenu$0$it-orsozoxi-android-orsonotes-async-CategoryMenuTask, reason: not valid java name */
    /* synthetic */ void m163xacebf8cc(View view) {
        this.notesMainActivity.startActivity(new Intent((Context) this.notesMainActivity, (Class<?>) SettingsActivity.class));
    }

    /* JADX INFO: renamed from: lambda$buildCategoryMenu$1$it-orsozoxi-android-orsonotes-async-CategoryMenuTask, reason: not valid java name */
    /* synthetic */ void m164xc707776b(View view) {
        view.setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.async.CategoryMenuTask$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.m163xacebf8cc(view2);
            }
        });
        buildCategoryMenuClickEvent();
        buildCategoryMenuLongClickEvent();
    }

    /* JADX INFO: renamed from: lambda$buildCategoryMenuClickEvent$3$it-orsozoxi-android-orsonotes-async-CategoryMenuTask, reason: not valid java name */
    /* synthetic */ void m165x1402dbd7(AdapterView adapterView, View view, int i, long j) {
        if (this.notesMainActivity.updateNavigation(String.valueOf(((Category) this.mDrawerCategoriesList.getAdapter().getItem(i)).getId()))) {
            this.mDrawerCategoriesList.setItemChecked(i, true);
            NonScrollableListView nonScrollableListView = this.mDrawerList;
            if (nonScrollableListView != null) {
                nonScrollableListView.setItemChecked(0, false);
                EventBus.getDefault().post(new NavigationUpdatedEvent(this.mDrawerCategoriesList.getItemAtPosition(i)));
            }
        }
    }

    /* JADX INFO: renamed from: lambda$buildCategoryMenuLongClickEvent$2$it-orsozoxi-android-orsonotes-async-CategoryMenuTask, reason: not valid java name */
    /* synthetic */ boolean m166x512dd1c(AdapterView adapterView, View view, int i, long j) {
        if (this.mDrawerCategoriesList.getAdapter() == null) {
            this.notesMainActivity.showMessage(R.string.category_deleted, ONStyle.ALERT);
            return true;
        }
        Object item = this.mDrawerCategoriesList.getAdapter().getItem(i);
        if (item == null) {
            return true;
        }
        this.notesMainActivity.editTag((Category) item);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Type inference failed for: r2v0, types: [android.app.Activity, it.orsozoxi.android.orsonotes.BaseActivity, it.orsozoxi.android.orsonotes.NotesMainActivity] */
    @Override // android.os.AsyncTask
    public void onPostExecute(List<Category> list) {
        if (isAlive()) {
            NonScrollableListView nonScrollableListView = this.mDrawerCategoriesList;
            ?? r2 = this.notesMainActivity;
            nonScrollableListView.setAdapter((ListAdapter) new CategoryBaseAdapter(r2, list, r2.getNavigationTmp()));
            if (list.isEmpty()) {
                setWidgetVisibility(this.settingsViewCat, false);
                setWidgetVisibility(this.settingsView, true);
            } else {
                setWidgetVisibility(this.settingsViewCat, true);
                setWidgetVisibility(this.settingsView, false);
            }
            this.mDrawerCategoriesList.justifyListViewHeightBasedOnChildren();
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
        this.mDrawerList = (NonScrollableListView) this.notesMainActivity.findViewById(R.id.drawer_nav_list);
        LayoutInflater layoutInflater = (LayoutInflater) this.notesMainActivity.getSystemService("layout_inflater");
        this.settingsView = this.notesMainActivity.findViewById(R.id.settings_view);
        NonScrollableListView nonScrollableListView = (NonScrollableListView) this.notesMainActivity.findViewById(R.id.drawer_tag_list);
        this.mDrawerCategoriesList = nonScrollableListView;
        if (nonScrollableListView.getAdapter() != null || this.mDrawerCategoriesList.getFooterViewsCount() != 0) {
            NonScrollableListView nonScrollableListView2 = this.mDrawerCategoriesList;
            this.settingsViewCat = nonScrollableListView2.getChildAt(nonScrollableListView2.getChildCount() - 1);
        } else {
            View viewInflate = layoutInflater.inflate(R.layout.drawer_category_list_footer, (ViewGroup) null);
            this.settingsViewCat = viewInflate;
            this.mDrawerCategoriesList.addFooterView(viewInflate);
        }
    }
}
