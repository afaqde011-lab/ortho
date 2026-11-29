package it.feio.android.pixlui.links;

import java.util.Locale;
import java.util.regex.Matcher;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class UrlCompleter {
    public static final String HASHTAG_SCHEME = "hashtag:";

    public static String complete(String str) {
        if (RegexPatternsConstants.EMAIL.matcher(str).matches()) {
            return "mailto:" + str;
        }
        if (RegexPatternsConstants.HASH_TAG.matcher(str).find()) {
            return HASHTAG_SCHEME + parseHashtag(str);
        }
        if (RegexPatternsConstants.HYPER_LINK.matcher(str).matches() && !str.toLowerCase(Locale.getDefault()).startsWith("http")) {
            return "http://" + str;
        }
        if (!RegexPatternsConstants.PHONE.matcher(str).matches()) {
            return str;
        }
        return "tel:" + str;
    }

    public static String parseHashtag(String str) {
        Matcher matcher = RegexPatternsConstants.HASH_TAG.matcher(str);
        return matcher.find() ? matcher.group() : "";
    }
}
