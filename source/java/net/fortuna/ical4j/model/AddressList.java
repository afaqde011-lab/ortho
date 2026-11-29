package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.Iterator;
import java.util.List;
import java.util.StringTokenizer;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.function.Function;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import net.fortuna.ical4j.util.CompatibilityHints;
import net.fortuna.ical4j.util.Strings;
import net.fortuna.ical4j.util.Uris;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class AddressList implements Serializable, Iterable<URI> {
    private static final long serialVersionUID = 81383256078213569L;
    private List<URI> addresses = new CopyOnWriteArrayList();

    public AddressList() {
    }

    public AddressList(String str) throws URISyntaxException {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            try {
                this.addresses.add(new URI(Uris.encode(Strings.unquote(stringTokenizer.nextToken()))));
            } catch (URISyntaxException e) {
                if (!CompatibilityHints.isHintEnabled(CompatibilityHints.KEY_RELAXED_PARSING)) {
                    throw e;
                }
            }
        }
    }

    public final boolean add(URI uri) {
        return this.addresses.add(uri);
    }

    public final boolean isEmpty() {
        return this.addresses.isEmpty();
    }

    @Override // java.lang.Iterable
    public final Iterator<URI> iterator() {
        return this.addresses.iterator();
    }

    public final boolean remove(URI uri) {
        return this.addresses.remove(uri);
    }

    public final int size() {
        return this.addresses.size();
    }

    public final String toString() {
        return (String) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(this.addresses), new Function() { // from class: net.fortuna.ical4j.model.AddressList$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Strings.quote(Uris.decode(Strings.valueOf((URI) obj)));
            }
        }), TimeKt$.ExternalSyntheticApiModelOutline0.m(","));
    }
}
