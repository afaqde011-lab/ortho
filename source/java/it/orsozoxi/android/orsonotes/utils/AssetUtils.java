package it.orsozoxi.android.orsonotes.utils;

import android.content.res.AssetManager;
import java.io.IOException;
import java.util.Arrays;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class AssetUtils {
    public static String[] list(String str, AssetManager assetManager) throws IOException {
        String[] list = assetManager.list(str);
        Arrays.sort(list);
        return list;
    }
}
