package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.util.Iterator;
import java.util.List;
import java.util.StringTokenizer;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class LocationTypeList implements Serializable, Iterable<String> {
    private static final long serialVersionUID = -9181735547604179160L;
    private List<String> locationTypes = new CopyOnWriteArrayList();

    public LocationTypeList() {
    }

    public LocationTypeList(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            this.locationTypes.add(stringTokenizer.nextToken());
        }
    }

    public final boolean add(String str) {
        return this.locationTypes.add(str);
    }

    public final boolean isEmpty() {
        return this.locationTypes.isEmpty();
    }

    @Override // java.lang.Iterable
    public final Iterator<String> iterator() {
        return this.locationTypes.iterator();
    }

    public final boolean remove(String str) {
        return this.locationTypes.remove(str);
    }

    public final int size() {
        return this.locationTypes.size();
    }

    public final String toString() {
        return (String) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(this.locationTypes), TimeKt$.ExternalSyntheticApiModelOutline0.m(","));
    }
}
