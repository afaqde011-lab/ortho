package com.app.orsozoxi;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.os.StrictMode;
import androidx.activity.ComponentActivity;
import androidx.core.content.ContextCompat;
import androidx.multidex.MultiDex;
import cat.ereza.customactivityoncrash.config.CaocConfig;
import com.app.orsozoxi.Youtube.Beans.PlaylistItemDetails;
import com.google.android.gms.common.GoogleApiAvailability;
import com.google.firebase.FirebaseApp;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.crashlytics.FirebaseCrashlytics;
import com.google.firebase.messaging.FirebaseMessaging;
import com.huawei.hms.push.HmsMessaging;
import com.nostra13.universalimageloader.cache.disc.naming.Md5FileNameGenerator;
import com.nostra13.universalimageloader.core.ImageLoader;
import com.nostra13.universalimageloader.core.ImageLoaderConfiguration;
import com.nostra13.universalimageloader.core.assist.QueueProcessingType;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import org.acra.annotation.AcraCore;
import org.acra.annotation.AcraToast;

/* JADX INFO: loaded from: classes3.dex */
@AcraCore(buildConfigClass = it.orsozoxi.android.orsonotes.BuildConfig.class)
@AcraToast(resText = R.string.crash_toast)
public class Orsozoxi extends OrsoNotes {
    private static FirebaseAnalytics mFirebaseAnalytics;
    private static PlaylistItemDetails selectedPlaylistItem;

    public static boolean isPlay_Store() {
        return true;
    }

    @Override // it.orsozoxi.android.orsonotes.OrsoNotes, androidx.multidex.MultiDexApplication, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        MultiDex.install(this);
    }

    private void enableStrictMode() {
        if (isDebugBuild()) {
            StrictMode.enableDefaults();
        }
    }

    @Override // it.orsozoxi.android.orsonotes.OrsoNotes, android.app.Application
    public void onCreate() {
        super.onCreate();
        initImageLoader(getApplicationContext());
        registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() { // from class: com.app.orsozoxi.Orsozoxi.1
            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityCreated(Activity activity, Bundle bundle) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityDestroyed(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityPaused(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityResumed(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStopped(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStarted(Activity activity) {
                if (activity instanceof ComponentActivity) {
                    StatusBarHelper.applyStatusBarColor((ComponentActivity) activity, ContextCompat.getColor(activity, R.color.colorPrimary), true);
                }
            }
        });
        FirebaseApp.initializeApp(this);
        activateFireBase(this);
        if (isPlay_Store()) {
            CaocConfig.Builder.create().backgroundMode(0).showErrorDetails(false).showRestartButton(true).trackActivities(false).logErrorOnRestart(true).errorDrawable(Integer.valueOf(R.mipmap.ic_launcher)).apply();
            FirebaseMessaging.getInstance().setAutoInitEnabled(true);
        }
        app.updateLanguage(this, "en");
        FirebaseCrashlytics.getInstance().setCrashlyticsCollectionEnabled(true);
        if (isPlay_Store()) {
            return;
        }
        if (!isGooglePlayServicesAvailable(this)) {
            HmsMessaging.getInstance(this).setAutoInitEnabled(true);
            HmsMessaging.getInstance(this).turnOnPush();
        } else {
            HmsMessaging.getInstance(this).setAutoInitEnabled(false);
            HmsMessaging.getInstance(this).turnOffPush();
        }
    }

    public boolean isGooglePlayServicesAvailable(Context context) {
        GoogleApiAvailability googleApiAvailability = GoogleApiAvailability.getInstance();
        int iIsGooglePlayServicesAvailable = googleApiAvailability.isGooglePlayServicesAvailable(context);
        if (iIsGooglePlayServicesAvailable == 0) {
            return true;
        }
        googleApiAvailability.isUserResolvableError(iIsGooglePlayServicesAvailable);
        return false;
    }

    public static void initImageLoader(Context context) {
        ImageLoader.getInstance().init(new ImageLoaderConfiguration.Builder(context).threadPriority(3).denyCacheImageMultipleSizesInMemory().diskCacheFileNameGenerator(new Md5FileNameGenerator()).diskCacheSize(52428800).tasksProcessingOrder(QueueProcessingType.LIFO).writeDebugLogs().build());
    }

    public static PlaylistItemDetails getSelectedPlaylistItem() {
        return selectedPlaylistItem;
    }

    public static void activateFireBase(Context context) {
        FirebaseApp.initializeApp(context);
        FirebaseAnalytics firebaseAnalytics = FirebaseAnalytics.getInstance(context);
        mFirebaseAnalytics = firebaseAnalytics;
        firebaseAnalytics.setAnalyticsCollectionEnabled(true);
    }

    public static void setSelectedPlaylistItem(PlaylistItemDetails playlistItemDetails) {
        selectedPlaylistItem = playlistItemDetails;
    }
}
