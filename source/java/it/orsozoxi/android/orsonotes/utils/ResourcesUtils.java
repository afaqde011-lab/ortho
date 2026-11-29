package it.orsozoxi.android.orsonotes.utils;

import android.content.Context;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class ResourcesUtils {

    public enum ResourceIdentifiers {
        XML,
        ID,
        ARRAY
    }

    public static int getXmlId(Context context, ResourceIdentifiers resourceIdentifiers, String str) {
        return context.getResources().getIdentifier(str, resourceIdentifiers.name().toLowerCase(), context.getPackageName());
    }
}
