package com.huawei.hms.audiokit;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.util.Log;
import com.huawei.hms.api.IRemoteCreator;
import com.huawei.hms.api.errorcode.HwAudioErrorCode;
import com.huawei.hms.audiokit.player.manager.UpdateActivity;
import com.huawei.hms.feature.dynamic.DynamicModule;
import com.huawei.hms.support.api.entity.core.CommonCode;
import net.zetetic.database.sqlcipher.SQLiteDatabase;

/* JADX INFO: loaded from: classes4.dex */
public class b {
    private static IRemoteCreator a = null;
    private static Context b = null;
    private static boolean c = false;
    private static String d = "huawei_module_audiokit";
    private static Context f;
    private static int g;
    private static Handler e = new Handler(Looper.getMainLooper());
    private static Runnable h = new a();

    private static void a(Context context, Bundle bundle, com.huawei.hms.audiokit.player.callback.a aVar) {
        if (bundle == null || context == null) {
            Log.w("DynamicRemoteImpl", "handleResultBundle ,err data");
            return;
        }
        int iA = d.a(bundle, com.huawei.hms.feature.dynamic.b.g);
        Log.i("DynamicRemoteImpl", "handleResultBundle,errorCode: " + iA);
        if (iA == 2) {
            Intent intent = (Intent) d.b(bundle, "resolution");
            if (intent == null) {
                Log.w("DynamicRemoteImpl", "Null intent,please check it.");
            } else {
                Log.i("DynamicRemoteImpl", "Get intent successfully.");
                Intent intent2 = new Intent(context, (Class<?>) UpdateActivity.class);
                intent2.setFlags(SQLiteDatabase.CREATE_IF_NECESSARY);
                Bundle bundle2 = new Bundle();
                bundle2.putParcelable(CommonCode.Resolution.HAS_RESOLUTION_FROM_APK, intent);
                intent2.putExtras(bundle2);
                c.a(context, intent2);
            }
            if (aVar != null) {
                aVar.onError(HwAudioErrorCode.ERROR_MODULE_NEED_UPDATE);
                return;
            }
            return;
        }
        if (iA == 4) {
            int i = g;
            if (i < 3) {
                g = i + 1;
                e.removeCallbacks(h);
                e.postDelayed(h, 2000L);
                return;
            } else {
                if (aVar != null) {
                    aVar.onError(HwAudioErrorCode.ERROR_MODULE_NOT_READY);
                }
                g = 0;
                return;
            }
        }
        if (iA == 5) {
            Log.e("DynamicRemoteImpl", "The DSF is not found on this device, could not load " + d);
            if (aVar != null) {
                aVar.onError(HwAudioErrorCode.ERROR_MODULE_NOT_PRESET_HSF);
                return;
            }
            return;
        }
        Log.e("DynamicRemoteImpl", "errcode is:" + iA);
        if (aVar != null) {
            if (iA == 1) {
                aVar.onError(HwAudioErrorCode.ERROR_MODULE_NOT_EXIST);
            }
            if (iA == 3) {
                aVar.onError(HwAudioErrorCode.ERROR_MODULE_INTER_ERROR);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0012 A[Catch: InstantiationException -> 0x0018, IllegalAccessException -> 0x001a, ClassNotFoundException -> 0x001c, LoadingException -> 0x0041, TryCatch #2 {LoadingException -> 0x0041, ClassNotFoundException -> 0x001c, IllegalAccessException -> 0x001a, InstantiationException -> 0x0018, blocks: (B:4:0x0005, B:6:0x000b, B:8:0x0014, B:7:0x0012), top: B:29:0x0005 }] */
    public static boolean a(Context context, com.huawei.hms.audiokit.player.callback.a aVar) {
        boolean z = false;
        if (context != null) {
            try {
                if (context.getApplicationContext() != null) {
                    f = context.getApplicationContext();
                } else {
                    f = context;
                }
                b(context);
            } catch (DynamicModule.LoadingException e2) {
                Bundle bundle = e2.getBundle();
                if (bundle == null) {
                    Log.e("DynamicRemoteImpl", "Load failed, and no available bundle info.", e2);
                } else {
                    a(context, bundle, aVar);
                    z = true;
                }
            } catch (ClassNotFoundException e3) {
                e = e3;
                Log.w("DynamicRemoteImpl", e.getClass().getSimpleName() + ": " + e.getMessage());
            } catch (IllegalAccessException e4) {
                e = e4;
                Log.w("DynamicRemoteImpl", e.getClass().getSimpleName() + ": " + e.getMessage());
            } catch (InstantiationException e5) {
                e = e5;
                Log.w("DynamicRemoteImpl", e.getClass().getSimpleName() + ": " + e.getMessage());
            }
        } else {
            f = context;
            b(context);
        }
        if (aVar != null) {
            if (c) {
                aVar.onSuccess();
            } else if (!z) {
                aVar.onError(HwAudioErrorCode.ERROR_UNKNOWN);
            }
        }
        return c;
    }

    public static Context b() {
        return b;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Context context) throws IllegalAccessException, InstantiationException, ClassNotFoundException, DynamicModule.LoadingException {
        if (b == null) {
            b = DynamicModule.load(context, DynamicModule.PREFER_REMOTE, d).getModuleContext();
        }
        Context context2 = b;
        if (context2 == null) {
            Log.e("DynamicRemoteImpl", "DynamicModule Load failed!");
            return;
        }
        if (c) {
            Log.i("DynamicRemoteImpl", "Already inited!");
            return;
        }
        Object objNewInstance = context2.getClassLoader().loadClass("com.huawei.hms.audiokit.dynamic.Creator").newInstance();
        if (objNewInstance instanceof IBinder) {
            a = IRemoteCreator.Stub.asInterface((IBinder) objNewInstance);
            c = true;
            g = 0;
        }
    }

    public static IRemoteCreator c() {
        return a;
    }
}
