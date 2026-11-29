package it.orsozoxi.android.orsonotes.helpers;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.os.Build;
import android.text.TextUtils;
import com.app.orsozoxi.Alarm.Alarm$;
import java.util.Locale;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class LanguageHelper {
    public static Locale getCurrentLocale(Context context) {
        return Build.VERSION.SDK_INT >= 24 ? Alarm$.ExternalSyntheticApiModelOutline0.m(Alarm$.ExternalSyntheticApiModelOutline0.m(context.getResources().getConfiguration()), 0) : context.getResources().getConfiguration().locale;
    }

    public static String getCurrentLocaleAsString(Context context) {
        return getCurrentLocale(context).toString();
    }

    private static Locale getLocale(String str) {
        return str.contains("_") ? new Locale(str.split("_")[0], str.split("_")[1]) : new Locale(str);
    }

    private static Context setLocale(Context context, Locale locale) {
        Configuration configuration = context.getResources().getConfiguration();
        configuration.locale = locale;
        context.getResources().updateConfiguration(configuration, null);
        return context;
    }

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
}
