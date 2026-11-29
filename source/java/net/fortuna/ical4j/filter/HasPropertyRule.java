package net.fortuna.ical4j.filter;

import java.util.function.Predicate;
import net.fortuna.ical4j.model.Component;
import net.fortuna.ical4j.model.Property;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class HasPropertyRule<T extends Component> implements Predicate<T> {
    private boolean matchEquals;
    private Property property;

    public HasPropertyRule(Property property) {
        this(property, false);
    }

    public HasPropertyRule(Property property, boolean z) {
        this.property = property;
        this.matchEquals = z;
    }

    @Override // java.util.function.Predicate
    public final boolean test(Component component) {
        boolean z = false;
        for (Property property : component.getProperties(this.property.getName())) {
            if ((this.matchEquals && this.property.equals(property)) || this.property.getValue().equals(property.getValue())) {
                z = true;
            }
        }
        return z;
    }
}
