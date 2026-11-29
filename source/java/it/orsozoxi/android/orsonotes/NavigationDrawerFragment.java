package it.orsozoxi.android.orsonotes;

import android.animation.ValueAnimator;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import androidx.appcompat.app.ActionBarDrawerToggle;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.Fragment;
import de.greenrobot.event.EventBus;
import it.orsozoxi.android.orsonotes.async.CategoryMenuTask;
import it.orsozoxi.android.orsonotes.async.MainMenuTask;
import it.orsozoxi.android.orsonotes.async.bus.CategoriesUpdatedEvent;
import it.orsozoxi.android.orsonotes.async.bus.DynamicNavigationReadyEvent;
import it.orsozoxi.android.orsonotes.async.bus.NavigationUpdatedEvent;
import it.orsozoxi.android.orsonotes.async.bus.NavigationUpdatedNavDrawerClosedEvent;
import it.orsozoxi.android.orsonotes.async.bus.NotesLoadedEvent;
import it.orsozoxi.android.orsonotes.async.bus.NotesUpdatedEvent;
import it.orsozoxi.android.orsonotes.async.bus.SwitchFragmentEvent;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.models.Category;
import it.orsozoxi.android.orsonotes.models.NavigationItem;
import it.orsozoxi.android.orsonotes.utils.Display;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class NavigationDrawerFragment extends Fragment {
    private boolean alreadyInitialized;
    private NotesMainActivity mActivity;
    DrawerLayout mDrawerLayout;
    ActionBarDrawerToggle mDrawerToggle;

    private void buildCategoriesMenu() {
        new CategoryMenuTask(this).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
    }

    private void buildMainMenu() {
        new MainMenuTask(this).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
    }

    private NotesMainActivity getMainActivity() {
        return getActivity();
    }

    public static boolean isDoublePanelActive() {
        return false;
    }

    private void refreshMenus() {
        buildMainMenu();
        LogDelegate.v("Finished main menu initialization");
        buildCategoriesMenu();
        LogDelegate.v("Finished categories menu initialization");
        this.mDrawerToggle.syncState();
    }

    void animateBurger(int i) {
        if (this.mDrawerToggle != null) {
            if (i == 0 || i == 1) {
                ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat((i + 1) % 2, i);
                valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: it.orsozoxi.android.orsonotes.NavigationDrawerFragment$$ExternalSyntheticLambda1
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        this.f$0.m121xa1798c62(valueAnimator);
                    }
                });
                valueAnimatorOfFloat.setInterpolator(new DecelerateInterpolator());
                valueAnimatorOfFloat.setDuration(500L);
                valueAnimatorOfFloat.start();
            }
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
    public void init() {
        LogDelegate.v("Started navigation drawer initialization");
        DrawerLayout drawerLayoutFindViewById = this.mActivity.findViewById(R.id.drawer_layout);
        this.mDrawerLayout = drawerLayoutFindViewById;
        drawerLayoutFindViewById.setFocusableInTouchMode(false);
        View viewFindViewById = getView().findViewById(R.id.left_drawer);
        viewFindViewById.setPadding(viewFindViewById.getPaddingLeft(), viewFindViewById.getPaddingTop(), viewFindViewById.getPaddingRight(), Display.getNavigationBarHeightKitkat(getActivity()));
        this.mDrawerToggle = new ActionBarDrawerToggle(this.mActivity, this.mDrawerLayout, getMainActivity().getToolbar(), R.string.drawer_open, R.string.drawer_close) { // from class: it.orsozoxi.android.orsonotes.NavigationDrawerFragment.1
            public void onDrawerClosed(View view) {
                NavigationDrawerFragment.this.mActivity.supportInvalidateOptionsMenu();
            }

            public void onDrawerOpened(View view) {
                NavigationDrawerFragment.this.mActivity.commitPending();
                NavigationDrawerFragment.this.mActivity.finishActionMode();
            }
        };
        if (isDoublePanelActive()) {
            this.mDrawerLayout.setDrawerLockMode(2);
        }
        this.mDrawerLayout.setDrawerShadow(R.drawable.drawer_shadow, 8388611);
        this.mDrawerLayout.addDrawerListener(this.mDrawerToggle);
        this.mDrawerToggle.setDrawerIndicatorEnabled(true);
        LogDelegate.v("Finished navigation drawer initialization");
    }

    /* JADX INFO: renamed from: lambda$animateBurger$1$it-orsozoxi-android-orsonotes-NavigationDrawerFragment, reason: not valid java name */
    /* synthetic */ void m121xa1798c62(ValueAnimator valueAnimator) {
        this.mDrawerToggle.onDrawerSlide(this.mDrawerLayout, ((Float) valueAnimator.getAnimatedValue()).floatValue());
    }

    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        this.mActivity = getActivity();
        init();
    }

    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setRetainInstance(true);
    }

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.fragment_navigation_drawer, viewGroup, false);
    }

    public void onEvent(CategoriesUpdatedEvent categoriesUpdatedEvent) {
        refreshMenus();
    }

    public void onEvent(final NavigationUpdatedEvent navigationUpdatedEvent) {
        if (navigationUpdatedEvent.navigationItem.getClass().isAssignableFrom(NavigationItem.class)) {
            this.mActivity.getSupportActionBar().setTitle(((NavigationItem) navigationUpdatedEvent.navigationItem).getText());
        } else {
            this.mActivity.getSupportActionBar().setTitle(((Category) navigationUpdatedEvent.navigationItem).getName());
        }
        if (this.mDrawerLayout != null) {
            if (!isDoublePanelActive()) {
                this.mDrawerLayout.closeDrawer(8388611);
            }
            new Handler().postDelayed(new Runnable() { // from class: it.orsozoxi.android.orsonotes.NavigationDrawerFragment$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    EventBus.getDefault().post(new NavigationUpdatedNavDrawerClosedEvent(navigationUpdatedEvent.navigationItem));
                }
            }, 400L);
        }
    }

    public void onEvent(NotesLoadedEvent notesLoadedEvent) {
        if (this.mDrawerLayout != null && !isDoublePanelActive()) {
            this.mDrawerLayout.setDrawerLockMode(0);
        }
        if (getMainActivity().getSupportFragmentManager().getBackStackEntryCount() == 0) {
            init();
        }
        refreshMenus();
        this.alreadyInitialized = true;
    }

    public void onEvent(SwitchFragmentEvent switchFragmentEvent) {
        if (SwitchFragmentEvent.Direction.CHILDREN.equals(switchFragmentEvent.direction)) {
            animateBurger(1);
        } else {
            animateBurger(0);
        }
    }

    public void onEventAsync(NotesUpdatedEvent notesUpdatedEvent) {
        this.alreadyInitialized = false;
    }

    public void onEventMainThread(DynamicNavigationReadyEvent dynamicNavigationReadyEvent) {
        if (this.alreadyInitialized) {
            this.alreadyInitialized = false;
        } else {
            refreshMenus();
        }
    }

    public void onStart() {
        super.onStart();
        EventBus.getDefault().register(this);
    }

    public void onStop() {
        super.onStop();
        EventBus.getDefault().unregister(this);
    }
}
