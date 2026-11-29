package net.fortuna.ical4j.transform.rfc5545;

import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.ServiceLoader;
import java.util.Set;
import net.fortuna.ical4j.model.Component;
import net.fortuna.ical4j.model.Property;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class RuleManager {
    private static final Set<Rfc5545PropertyRule<? extends Property>> PROPERTY_RULES = new LinkedHashSet();
    private static final Set<Rfc5545ComponentRule<? extends Component>> COMPONENT_RULES = new LinkedHashSet();

    static {
        for (Rfc5545PropertyRule<? extends Property> rfc5545PropertyRule : ServiceLoader.load(Rfc5545PropertyRule.class)) {
            rfc5545PropertyRule.getSupportedType().getClass();
            PROPERTY_RULES.add(rfc5545PropertyRule);
        }
        for (Rfc5545ComponentRule<? extends Component> rfc5545ComponentRule : ServiceLoader.load(Rfc5545ComponentRule.class)) {
            rfc5545ComponentRule.getSupportedType().getClass();
            COMPONENT_RULES.add(rfc5545ComponentRule);
        }
    }

    public static void applyTo(Component component) {
        Iterator<Rfc5545ComponentRule<Component>> it = getSupportedRulesFor(component).iterator();
        while (it.hasNext()) {
            it.next().applyTo(component);
        }
    }

    public static void applyTo(Property property) {
        Iterator<Rfc5545PropertyRule<Property>> it = getSupportedRulesFor(property).iterator();
        while (it.hasNext()) {
            it.next().applyTo(property);
        }
    }

    private static Set<Rfc5545ComponentRule<Component>> getSupportedRulesFor(Component component) {
        component.getClass();
        LinkedHashSet linkedHashSet = new LinkedHashSet(1);
        for (Rfc5545ComponentRule<? extends Component> rfc5545ComponentRule : COMPONENT_RULES) {
            if (rfc5545ComponentRule.getSupportedType().isInstance(component)) {
                linkedHashSet.add(rfc5545ComponentRule);
            }
        }
        return linkedHashSet;
    }

    private static Set<Rfc5545PropertyRule<Property>> getSupportedRulesFor(Property property) {
        property.getClass();
        LinkedHashSet linkedHashSet = new LinkedHashSet(1);
        for (Rfc5545PropertyRule<? extends Property> rfc5545PropertyRule : PROPERTY_RULES) {
            if (rfc5545PropertyRule.getSupportedType().isInstance(property)) {
                linkedHashSet.add(rfc5545PropertyRule);
            }
        }
        return linkedHashSet;
    }
}
