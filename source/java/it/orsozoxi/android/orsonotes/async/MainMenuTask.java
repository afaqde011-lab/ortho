package it.orsozoxi.android.orsonotes.async;

import android.content.SharedPreferences;
import android.content.res.TypedArray;
import android.os.AsyncTask;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import androidx.fragment.app.Fragment;
import de.greenrobot.event.EventBus;
import it.orsozoxi.android.orsonotes.NotesMainActivity;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.async.bus.NavigationUpdatedEvent;
import it.orsozoxi.android.orsonotes.models.NavigationItem;
import it.orsozoxi.android.orsonotes.models.adapters.NavDrawerAdapter;
import it.orsozoxi.android.orsonotes.models.misc.DynamicNavigationLookupTable;
import it.orsozoxi.android.orsonotes.models.views.NonScrollableListView;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class MainMenuTask extends AsyncTask<Void, Void, List<NavigationItem>> {
    NonScrollableListView mDrawerCategoriesList;
    NonScrollableListView mDrawerList;
    private final WeakReference<Fragment> mFragmentWeakReference;
    private final NotesMainActivity notesMainActivity;

    /* JADX WARN: Type inference failed for: r2v2, types: [android.app.Activity, it.orsozoxi.android.orsonotes.NotesMainActivity] */
    public MainMenuTask(Fragment fragment) {
        this.mFragmentWeakReference = new WeakReference<>(fragment);
        ?? r2 = (NotesMainActivity) fragment.getActivity();
        this.notesMainActivity = r2;
        this.mDrawerList = (NonScrollableListView) r2.findViewById(R.id.drawer_nav_list);
        this.mDrawerCategoriesList = (NonScrollableListView) r2.findViewById(R.id.drawer_tag_list);
    }

    private List<NavigationItem> buildMainMenu() {
        if (!isAlive()) {
            return new ArrayList();
        }
        String[] stringArray = this.notesMainActivity.getResources().getStringArray(R.array.navigation_list);
        TypedArray typedArrayObtainTypedArray = this.notesMainActivity.getResources().obtainTypedArray(R.array.navigation_list_icons);
        TypedArray typedArrayObtainTypedArray2 = this.notesMainActivity.getResources().obtainTypedArray(R.array.navigation_list_icons_selected);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < stringArray.length; i++) {
            if (!checkSkippableItem(i)) {
                arrayList.add(new NavigationItem(i, stringArray[i], typedArrayObtainTypedArray.getResourceId(i, 0), typedArrayObtainTypedArray2.getResourceId(i, 0)));
            }
        }
        return arrayList;
    }

    private boolean checkSkippableItem(int i) {
        SharedPreferences sharedPreferences = this.notesMainActivity.getSharedPreferences("OrsoNotes", 4);
        boolean z = sharedPreferences.getBoolean("settings_dynamic_menu", true);
        DynamicNavigationLookupTable dynamicNavigationLookupTable = z ? DynamicNavigationLookupTable.getInstance() : null;
        if (i != 1) {
            if (i != 2) {
                if (i != 3) {
                    if (i == 4 && (!sharedPreferences.getBoolean("settings_show_uncategorized", false) || (z && dynamicNavigationLookupTable.getUncategorized() == 0))) {
                        return true;
                    }
                } else if (z && dynamicNavigationLookupTable.getTrashed() == 0) {
                    return true;
                }
            } else if (z && dynamicNavigationLookupTable.getReminders() == 0) {
                return true;
            }
        } else if (z && dynamicNavigationLookupTable.getArchived() == 0) {
            return true;
        }
        return false;
    }

    private boolean isAlive() {
        return (this.mFragmentWeakReference.get() == null || !this.mFragmentWeakReference.get().isAdded() || this.mFragmentWeakReference.get().getActivity() == null || this.mFragmentWeakReference.get().getActivity().isFinishing()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    public List<NavigationItem> doInBackground(Void... voidArr) {
        return buildMainMenu();
    }

    /* JADX INFO: renamed from: lambda$onPostExecute$0$it-orsozoxi-android-orsonotes-async-MainMenuTask, reason: not valid java name */
    /* synthetic */ void m167x6a4f4ddc(List list, AdapterView adapterView, View view, int i, long j) {
        if (this.notesMainActivity.updateNavigation(this.mFragmentWeakReference.get().getResources().getStringArray(R.array.navigation_list_codes)[((NavigationItem) list.get(i)).getArrayIndex()])) {
            this.mDrawerList.setItemChecked(i, true);
            NonScrollableListView nonScrollableListView = this.mDrawerCategoriesList;
            if (nonScrollableListView != null) {
                nonScrollableListView.setItemChecked(0, false);
            }
            this.notesMainActivity.getIntent().setAction("android.intent.action.MAIN");
            EventBus.getDefault().post(new NavigationUpdatedEvent(this.mDrawerList.getItemAtPosition(i)));
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    public void onPostExecute(final List<NavigationItem> list) {
        if (isAlive()) {
            this.mDrawerList.setAdapter((ListAdapter) new NavDrawerAdapter(this.notesMainActivity, list));
            this.mDrawerList.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: it.orsozoxi.android.orsonotes.async.MainMenuTask$$ExternalSyntheticLambda0
                @Override // android.widget.AdapterView.OnItemClickListener
                public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                    this.f$0.m167x6a4f4ddc(list, adapterView, view, i, j);
                }
            });
            this.mDrawerList.justifyListViewHeightBasedOnChildren();
        }
    }
}
