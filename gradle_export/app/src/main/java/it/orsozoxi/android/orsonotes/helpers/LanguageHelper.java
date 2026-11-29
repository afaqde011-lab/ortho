package it.orsozoxi.android.orsonotes.helpers;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.os.Build;
import android.text.TextUtils;
import com.ibm.icu.impl.locale.BaseLocale;
import java.util.Locale;

/* JADX INFO: loaded from: classes5.dex */
public abstract class LanguageHelper {
    public static Context updateLanguage(Context context, String str) {
        Locale locale;
        SharedPreferences sharedPreferences = context.getSharedPreferences("OrsoNotes", 4);
        String string = sharedPreferences.getString("settings_language", "");
        if (TextUtils.isEmpty(string) && str == null) {
            locale = Locale.getDefault();
            sharedPreferences.edit().putString("settings_language", locale.toString()).commit();
        } else if (str != null) {
            Locale locale2 = getLocale(str);
            sharedPreferences.edit().putString("settings_language", str).commit();
            locale = locale2;
        } else {
            locale = !TextUtils.isEmpty(string) ? getLocale(string) : null;
        }
        return setLocale(context, locale);
    }

    private static Context setLocale(Context context, Locale locale) {
        Configuration configuration = context.getResources().getConfiguration();
        configuration.locale = locale;
        context.getResources().updateConfiguration(configuration, null);
        return context;
    }

    private static Locale getLocale(String str) {
        if (str.contains(BaseLocale.SEP)) {
            return new Locale(str.split(BaseLocale.SEP)[0], str.split(BaseLocale.SEP)[1]);
        }
        return new Locale(str);
    }

    public static String getCurrentLocaleAsString(Context context) {
        return getCurrentLocale(context).toString();
    }

    public static Locale getCurrentLocale(Context context) {
        if (Build.VERSION.SDK_INT >= 24) {
            return context.getResources().getConfiguration().getLocales().get(0);
        }
        return context.getResources().getConfiguration().locale;
    }
}
