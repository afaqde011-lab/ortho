package com.google.android.apps.dashclock.api;

import android.app.Service;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.apps.dashclock.api.internal.IExtension;
import com.google.android.apps.dashclock.api.internal.IExtensionHost;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public abstract class DashClockExtension extends Service {
    public static final String ACTION_EXTENSION = "com.google.android.apps.dashclock.Extension";
    private static final Signature DASHCLOCK_SIGNATURE = new Signature("308203523082023aa00302010202044c1132a9300d06092a864886f70d0101050500306b310b30090603550406130255533110300e06035504081307556e6b6e6f776e3110300e06035504071307556e6b6e6f776e3110300e060355040a1307556e6b6e6f776e3110300e060355040b1307556e6b6e6f776e311430120603550403130b526f6d616e204e7572696b301e170d3130303631303138343435375a170d3337313032363138343435375a306b310b30090603550406130255533110300e06035504081307556e6b6e6f776e3110300e06035504071307556e6b6e6f776e3110300e060355040a1307556e6b6e6f776e3110300e060355040b1307556e6b6e6f776e311430120603550403130b526f6d616e204e7572696b30820122300d06092a864886f70d01010105000382010f003082010a02820101008906222723a4b30dca6f0702b041e6f361e38e35105ec530bf43f4f1786737fefe6ccfa3b038a3700ea685dd185112a0a8f96327d3373de28e05859a87bde82372baed5618082121d6946e4affbdfb6771abb782147d58a2323518b34efcce144ec3e45fb2556eba1c40b42ccbcc1266c9469b5447edf09d5cf8e2ed62cfb3bd902e47f48a11a815a635c3879c882eae923c7f73bfba4039b7c19930617e3326fa163b924eda398bacc0d6ef8643a32223ce1d767734e866553ad50d11fb22ac3a15ba021a6a3904a95ed65f54142256cb0db90038dd55adfeeb18d3ffb085c4380817268f039119ecbdfca843e4b82209947fd88470b3d8c76fc15878fbc4f10203010001300d06092a864886f70d0101050500038201010047063efdd5011adb69cca6461a57443fef59243f85e5727ec0d67513bb04b650b1144fc1f54e09789c278171c52b9305a7265cafc13b89d91eb37ddce34a5c1f17c8c36f86c957c4e9cacc19e6822e0a5711f2cfba2c5913ba582ab69485548b13072bc736310b9da85a716d0418e6449450cedadfc1c897f93ed6189cfa0a02b893125bd4b1c4e4dd50c1ad33e221120b8488841763a3361817081e76911e76d3adcf94b23c758ceb955f9fdf8ef4a8351fc279867a25729f081b511209e96dfa8520225b810072de5e8eefc1a6cc22f46857e2cc4fd1a1eaac76054f34352b63c9d53691515b42cc771f195343e61397cb7b04ada2a627410d29c214976d13");
    public static final String EXTRA_FROM_DASHCLOCK_SETTINGS = "com.google.android.apps.dashclock.extra.FROM_DASHCLOCK_SETTINGS";
    public static final String PERMISSION_READ_EXTENSION_DATA = "com.google.android.apps.dashclock.permission.READ_EXTENSION_DATA";
    private static final int PROTOCOL_VERSION_WORLD_READABILITY = 2;
    private static final String TAG = "DashClockExtension";
    public static final int UPDATE_REASON_CONTENT_CHANGED = 4;
    public static final int UPDATE_REASON_INITIAL = 1;
    public static final int UPDATE_REASON_MANUAL = 6;
    public static final int UPDATE_REASON_PERIODIC = 2;
    public static final int UPDATE_REASON_SCREEN_ON = 5;
    public static final int UPDATE_REASON_SETTINGS_CHANGED = 3;
    public static final int UPDATE_REASON_UNKNOWN = 0;
    private IExtensionHost mHost;
    private volatile Handler mServiceHandler;
    private volatile Looper mServiceLooper;
    private boolean mInitialized = false;
    private boolean mIsWorldReadable = false;
    private IExtension.Stub mBinder = new IExtension.Stub() { // from class: com.google.android.apps.dashclock.api.DashClockExtension.1
        /* JADX WARN: Code restructure failed: missing block: B:14:0x003a, code lost:
        
            if (com.google.android.apps.dashclock.api.DashClockExtension.DASHCLOCK_SIGNATURE.equals(r0.signatures[0]) != false) goto L18;
         */
        @Override // com.google.android.apps.dashclock.api.internal.IExtension
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void onInitialize(com.google.android.apps.dashclock.api.internal.IExtensionHost r6, boolean r7) throws android.os.RemoteException {
            /*
                r5 = this;
                com.google.android.apps.dashclock.api.DashClockExtension r0 = com.google.android.apps.dashclock.api.DashClockExtension.this
                boolean r0 = com.google.android.apps.dashclock.api.DashClockExtension.access$000(r0)
                r1 = 1
                if (r0 != 0) goto L4a
                com.google.android.apps.dashclock.api.DashClockExtension r0 = com.google.android.apps.dashclock.api.DashClockExtension.this
                android.content.pm.PackageManager r0 = r0.getPackageManager()
                int r2 = getCallingUid()
                java.lang.String[] r2 = r0.getPackagesForUid(r2)
                if (r2 == 0) goto L3d
                int r3 = r2.length
                if (r3 <= 0) goto L3d
                r3 = 0
                r2 = r2[r3]     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L3d
                r4 = 64
                android.content.pm.PackageInfo r0 = r0.getPackageInfo(r2, r4)     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L3d
                android.content.pm.Signature[] r2 = r0.signatures     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L3d
                if (r2 == 0) goto L3d
                android.content.pm.Signature[] r2 = r0.signatures     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L3d
                int r2 = r2.length     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L3d
                if (r2 != r1) goto L3d
                android.content.pm.Signature r2 = com.google.android.apps.dashclock.api.DashClockExtension.access$100()     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L3d
                android.content.pm.Signature[] r0 = r0.signatures     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L3d
                r0 = r0[r3]     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L3d
                boolean r0 = r2.equals(r0)     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L3d
                if (r0 == 0) goto L3d
                goto L4a
            L3d:
                java.lang.String r6 = "DashClockExtension"
                java.lang.String r7 = "Caller is not official DashClock app and this extension is not world-readable."
                android.util.Log.e(r6, r7)
                java.lang.SecurityException r6 = new java.lang.SecurityException
                r6.<init>(r7)
                throw r6
            L4a:
                com.google.android.apps.dashclock.api.DashClockExtension r0 = com.google.android.apps.dashclock.api.DashClockExtension.this
                com.google.android.apps.dashclock.api.DashClockExtension.access$202(r0, r6)
                com.google.android.apps.dashclock.api.DashClockExtension r6 = com.google.android.apps.dashclock.api.DashClockExtension.this
                boolean r6 = com.google.android.apps.dashclock.api.DashClockExtension.access$300(r6)
                if (r6 != 0) goto L61
                com.google.android.apps.dashclock.api.DashClockExtension r6 = com.google.android.apps.dashclock.api.DashClockExtension.this
                r6.onInitialize(r7)
                com.google.android.apps.dashclock.api.DashClockExtension r6 = com.google.android.apps.dashclock.api.DashClockExtension.this
                com.google.android.apps.dashclock.api.DashClockExtension.access$302(r6, r1)
            L61:
                return
            */
            throw new UnsupportedOperationException("Method not decompiled: com.google.android.apps.dashclock.api.DashClockExtension.AnonymousClass1.onInitialize(com.google.android.apps.dashclock.api.internal.IExtensionHost, boolean):void");
        }

        @Override // com.google.android.apps.dashclock.api.internal.IExtension
        public void onUpdate(final int i) throws RemoteException {
            if (DashClockExtension.this.mInitialized) {
                DashClockExtension.this.mServiceHandler.post(new Runnable() { // from class: com.google.android.apps.dashclock.api.DashClockExtension.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        DashClockExtension.this.onUpdateData(i);
                    }
                });
            }
        }
    };

    protected DashClockExtension() {
    }

    private void loadMetaData() {
        try {
            Bundle bundle = getPackageManager().getServiceInfo(new ComponentName(this, getClass()), 128).metaData;
            if (bundle != null) {
                this.mIsWorldReadable = bundle.getInt("protocolVersion") >= 2 && bundle.getBoolean("worldReadable");
            }
        } catch (PackageManager.NameNotFoundException unused) {
            Log.w(TAG, "Could not load metadata (e.g. world readable) for extension.");
        }
    }

    protected final void addWatchContentUris(String[] strArr) {
        try {
            this.mHost.addWatchContentUris(strArr);
        } catch (RemoteException e) {
            Log.e(TAG, "Couldn't watch content URIs.", e);
        }
    }

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        return this.mBinder;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        loadMetaData();
        HandlerThread handlerThread = new HandlerThread("DashClockExtension:" + getClass().getSimpleName());
        handlerThread.start();
        this.mServiceLooper = handlerThread.getLooper();
        this.mServiceHandler = new Handler(this.mServiceLooper);
    }

    @Override // android.app.Service
    public void onDestroy() {
        this.mServiceHandler.removeCallbacksAndMessages(null);
        this.mServiceLooper.quit();
    }

    protected void onInitialize(boolean z) {
    }

    protected abstract void onUpdateData(int i);

    protected final void publishUpdate(ExtensionData extensionData) {
        try {
            this.mHost.publishUpdate(extensionData);
        } catch (RemoteException e) {
            Log.e(TAG, "Couldn't publish updated extension data.", e);
        }
    }

    protected final void removeAllWatchContentUris() {
        try {
            this.mHost.removeAllWatchContentUris();
        } catch (RemoteException e) {
            Log.e(TAG, "Couldn't stop watching content URIs.", e);
        }
    }

    protected final void setUpdateWhenScreenOn(boolean z) {
        try {
            this.mHost.setUpdateWhenScreenOn(z);
        } catch (RemoteException e) {
            Log.e(TAG, "Couldn't set the extension to update upon ACTION_SCREEN_ON.", e);
        }
    }
}
