package net.fortuna.ical4j.model;

import java.io.IOException;
import java.io.Serializable;
import java.net.URISyntaxException;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.function.Function;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import net.fortuna.ical4j.model.Property;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class PropertyList<T extends Property> extends ArrayList<T> implements Serializable {
    private static final long serialVersionUID = -8875923766224921031L;

    public PropertyList() {
    }

    public PropertyList(int i) {
        super(i);
    }

    public PropertyList(PropertyList<? extends T> propertyList) throws URISyntaxException, IOException, ParseException {
        Iterator<? extends T> it = propertyList.iterator();
        while (it.hasNext()) {
            add(it.next().copy());
        }
    }

    @Override // java.util.ArrayList, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(T t) {
        return super.add(t);
    }

    public final <C extends T> PropertyList<C> getProperties(String str) {
        PropertyList<C> propertyList = new PropertyList<>();
        for (T t : this) {
            if (t.getName().equalsIgnoreCase(str)) {
                propertyList.add((Property) t);
            }
        }
        return propertyList;
    }

    /* JADX WARN: Type inference failed for: r1v2, types: [R, net.fortuna.ical4j.model.Property] */
    public final <R> R getProperty(String str) {
        for (T t : this) {
            if (t.getName().equalsIgnoreCase(str)) {
                return t;
            }
        }
        return null;
    }

    public final boolean remove(Property property) {
        return super.remove((Object) property);
    }

    @Override // java.util.AbstractCollection
    public final String toString() {
        return (String) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(stream(), new Function() { // from class: net.fortuna.ical4j.model.PropertyList$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Property) obj).toString();
            }
        }), TimeKt$.ExternalSyntheticApiModelOutline0.m(""));
    }
}
