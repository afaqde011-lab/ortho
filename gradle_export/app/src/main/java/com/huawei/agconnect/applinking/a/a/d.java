package com.huawei.agconnect.applinking.a.a;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import com.huawei.agconnect.common.api.Logger;
import com.huawei.agconnect.config.impl.Hex;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;

/* JADX INFO: loaded from: classes4.dex */
public class d {
    public static String a(Context context, String str) {
        PackageManager packageManager;
        String str2;
        if (context == null || TextUtils.isEmpty(str) || (packageManager = context.getPackageManager()) == null) {
            return null;
        }
        try {
            PackageInfo packageInfo = packageManager.getPackageInfo(str, 64);
            if (packageInfo == null) {
                return null;
            }
            byte[] byteArray = packageInfo.signatures[0].toByteArray();
            MessageDigest messageDigest = MessageDigest.getInstance(MessageDigestAlgorithms.SHA_256);
            if (messageDigest != null) {
                return Hex.encodeHexString(messageDigest.digest(byteArray));
            }
            return null;
        } catch (PackageManager.NameNotFoundException unused) {
            str2 = "not found: " + str;
            Logger.e("AppLinkingSDK", str2);
            return null;
        } catch (RuntimeException unused2) {
            str2 = "get packageInfo runtimeException";
            Logger.e("AppLinkingSDK", str2);
            return null;
        } catch (NoSuchAlgorithmException unused3) {
            str2 = "not found sha256 digest";
            Logger.e("AppLinkingSDK", str2);
            return null;
        }
    }

    public static boolean a(ApplicationInfo applicationInfo) {
        return (applicationInfo.flags & 128) != 0;
    }

    public static boolean b(Context context, String str) {
        PackageManager packageManager;
        StringBuilder sb;
        ApplicationInfo applicationInfo;
        if (context == null || TextUtils.isEmpty(str) || (packageManager = context.getPackageManager()) == null) {
            return false;
        }
        try {
            applicationInfo = packageManager.getApplicationInfo(str, 0);
        } catch (PackageManager.NameNotFoundException unused) {
            sb = new StringBuilder("not found: ");
            sb.append(str);
            Logger.e("AppLinkingSDK", sb.toString());
            applicationInfo = null;
        } catch (Exception unused2) {
            sb = new StringBuilder("getApplicationInfo Exception: ");
            sb.append(str);
            Logger.e("AppLinkingSDK", sb.toString());
            applicationInfo = null;
        }
        if (applicationInfo != null) {
            return a(applicationInfo) || b(applicationInfo);
        }
        return false;
    }

    public static boolean b(ApplicationInfo applicationInfo) {
        return (applicationInfo.flags & 1) != 0;
    }
}
