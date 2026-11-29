package it.orsozoxi.android.orsonotes.utils;

import android.content.Context;
import androidx.core.app.NotificationCompat;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.models.Category;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes5.dex */
public abstract class Navigation {
    public static int getNavigation() {
        String[] stringArray = OrsoNotes.getAppContext().getResources().getStringArray(R.array.navigation_list_codes);
        String navigationText = getNavigationText();
        if (stringArray[0].equals(navigationText)) {
            return 0;
        }
        if (stringArray[1].equals(navigationText)) {
            return 1;
        }
        if (stringArray[2].equals(navigationText)) {
            return 2;
        }
        if (stringArray[3].equals(navigationText)) {
            return 3;
        }
        return stringArray[4].equals(navigationText) ? 4 : 5;
    }

    public static String getNavigationText() {
        Context appContext = OrsoNotes.getAppContext();
        return appContext.getSharedPreferences(Constants.PREFS_NAME, 4).getString(NotificationCompat.CATEGORY_NAVIGATION, appContext.getResources().getStringArray(R.array.navigation_list_codes)[0]);
    }

    public static Long getCategory() {
        if (getNavigation() == 5) {
            return Long.valueOf(OrsoNotes.getAppContext().getSharedPreferences(Constants.PREFS_NAME, 4).getString(NotificationCompat.CATEGORY_NAVIGATION, ""));
        }
        return null;
    }

    public static boolean checkNavigation(int i) {
        return checkNavigation(new Integer[]{Integer.valueOf(i)});
    }

    public static boolean checkNavigation(Integer[] numArr) {
        int navigation = getNavigation();
        ArrayList arrayList = new ArrayList(Arrays.asList(numArr));
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            if (navigation == ((Integer) obj).intValue()) {
                return true;
            }
        }
        return false;
    }

    public static boolean checkNavigationCategory(Category category) {
        Context appContext = OrsoNotes.getAppContext();
        return category != null && appContext.getSharedPreferences(Constants.PREFS_NAME, 4).getString(NotificationCompat.CATEGORY_NAVIGATION, appContext.getResources().getStringArray(R.array.navigation_list_codes)[0]).equals(String.valueOf(category.getId()));
    }
}
