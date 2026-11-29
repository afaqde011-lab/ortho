package it.orsozoxi.android.orsonotes.factory;

import android.net.Uri;
import android.provider.MediaStore;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class MediaStoreFactory {
    public Uri createURI(String str) {
        str.getClass();
        str.hashCode();
        switch (str) {
            case "audio":
                return MediaStore.Audio.Media.EXTERNAL_CONTENT_URI;
            case "image":
                return MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
            case "video":
                return MediaStore.Video.Media.EXTERNAL_CONTENT_URI;
            default:
                return null;
        }
    }
}
