package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.net.URISyntaxException;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.function.Consumer;
import java.util.function.Function;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import org.apache.commons.lang3.builder.HashCodeBuilder;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ParameterList implements Serializable, Iterable<Parameter> {
    private static final long serialVersionUID = -1913059830016450169L;
    private final List<Parameter> parameters;

    public ParameterList() {
        this(false);
    }

    public ParameterList(ParameterList parameterList, boolean z) {
        final CopyOnWriteArrayList copyOnWriteArrayList = new CopyOnWriteArrayList();
        parameterList.forEach(new Consumer() { // from class: net.fortuna.ical4j.model.ParameterList$$ExternalSyntheticLambda1
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ParameterList.lambda$new$0(copyOnWriteArrayList, (Parameter) obj);
            }
        });
        if (z) {
            this.parameters = Collections.unmodifiableList(copyOnWriteArrayList);
        } else {
            this.parameters = copyOnWriteArrayList;
        }
    }

    public ParameterList(boolean z) {
        if (z) {
            this.parameters = Collections.EMPTY_LIST;
        } else {
            this.parameters = new CopyOnWriteArrayList();
        }
    }

    static /* synthetic */ void lambda$new$0(List list, Parameter parameter) {
        try {
            list.add(parameter.copy());
        } catch (URISyntaxException e) {
            throw new IllegalArgumentException(e);
        }
    }

    public final boolean add(Parameter parameter) {
        if (parameter != null) {
            return this.parameters.add(parameter);
        }
        throw new IllegalArgumentException("Trying to add null Parameter");
    }

    public final boolean equals(Object obj) {
        return obj instanceof ParameterList ? Objects.equals(this.parameters, ((ParameterList) obj).parameters) : super.equals(obj);
    }

    public final <T extends Parameter> T getParameter(String str) {
        Iterator<Parameter> it = this.parameters.iterator();
        while (it.hasNext()) {
            T t = (T) it.next();
            if (str.equalsIgnoreCase(t.getName())) {
                return t;
            }
        }
        return null;
    }

    public final ParameterList getParameters(String str) {
        ParameterList parameterList = new ParameterList();
        for (Parameter parameter : this.parameters) {
            if (parameter.getName().equalsIgnoreCase(str)) {
                parameterList.add(parameter);
            }
        }
        return parameterList;
    }

    public final int hashCode() {
        return new HashCodeBuilder().append(this.parameters).toHashCode();
    }

    public final boolean isEmpty() {
        return this.parameters.isEmpty();
    }

    @Override // java.lang.Iterable
    public final Iterator<Parameter> iterator() {
        return this.parameters.iterator();
    }

    public final boolean remove(Parameter parameter) {
        return this.parameters.remove(parameter);
    }

    public final void removeAll(String str) {
        this.parameters.removeAll(getParameters(str).parameters);
    }

    public final boolean replace(Parameter parameter) {
        Iterator<Parameter> it = getParameters(parameter.getName()).iterator();
        while (it.hasNext()) {
            remove(it.next());
        }
        return add(parameter);
    }

    public final int size() {
        return this.parameters.size();
    }

    public final String toString() {
        return !this.parameters.isEmpty() ? (String) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(TimeKt$.ExternalSyntheticApiModelOutline0.m(this.parameters), new Function() { // from class: net.fortuna.ical4j.model.ParameterList$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Parameter) obj).toString();
            }
        }), TimeKt$.ExternalSyntheticApiModelOutline0.m(";", ";", "")) : "";
    }
}
