package androidx.core.os;

import android.os.LocaleList;
import androidx.activity.ComponentDialog$;
import androidx.compose.material3.internal.Listener$;
import java.util.Locale;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
final class LocaleListPlatformWrapper implements LocaleListInterface {
    private final LocaleList mLocaleList;

    LocaleListPlatformWrapper(Object obj) {
        this.mLocaleList = Profiling$$ExternalSyntheticApiModelOutline0.m1430m(obj);
    }

    public boolean equals(Object obj) {
        return ComponentDialog$.ExternalSyntheticApiModelOutline0.m(this.mLocaleList, ((LocaleListInterface) obj).getLocaleList());
    }

    @Override // androidx.core.os.LocaleListInterface
    public Locale get(int i) {
        return Listener$.ExternalSyntheticApiModelOutline0.m(this.mLocaleList, i);
    }

    @Override // androidx.core.os.LocaleListInterface
    public Locale getFirstMatch(String[] strArr) {
        return this.mLocaleList.getFirstMatch(strArr);
    }

    @Override // androidx.core.os.LocaleListInterface
    public Object getLocaleList() {
        return this.mLocaleList;
    }

    public int hashCode() {
        return this.mLocaleList.hashCode();
    }

    @Override // androidx.core.os.LocaleListInterface
    public int indexOf(Locale locale) {
        return this.mLocaleList.indexOf(locale);
    }

    @Override // androidx.core.os.LocaleListInterface
    public boolean isEmpty() {
        return ComponentDialog$.ExternalSyntheticApiModelOutline0.m(this.mLocaleList);
    }

    @Override // androidx.core.os.LocaleListInterface
    public int size() {
        return this.mLocaleList.size();
    }

    @Override // androidx.core.os.LocaleListInterface
    public String toLanguageTags() {
        return ComponentDialog$.ExternalSyntheticApiModelOutline0.m(this.mLocaleList);
    }

    public String toString() {
        return this.mLocaleList.toString();
    }
}
