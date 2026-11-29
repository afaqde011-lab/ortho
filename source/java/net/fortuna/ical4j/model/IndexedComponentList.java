package net.fortuna.ical4j.model;

import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import net.fortuna.ical4j.model.Component;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class IndexedComponentList<T extends Component> {
    private final ComponentList<T> EMPTY_LIST = new ComponentList<>();
    private Map<String, ComponentList<T>> index;

    public IndexedComponentList(ComponentList<T> componentList, String str) {
        HashMap map = new HashMap();
        for (T t : componentList) {
            for (Property property : t.getProperties(str)) {
                ComponentList componentList2 = (ComponentList) map.get(property.getValue());
                if (componentList2 == null) {
                    componentList2 = new ComponentList();
                    map.put(property.getValue(), componentList2);
                }
                componentList2.add(t);
            }
        }
        this.index = Collections.unmodifiableMap(map);
    }

    public T getComponent(String str) {
        ComponentList<T> components = getComponents(str);
        if (components.isEmpty()) {
            return null;
        }
        return components.get(0);
    }

    public ComponentList<T> getComponents(String str) {
        ComponentList<T> componentList = this.index.get(str);
        return componentList == null ? this.EMPTY_LIST : componentList;
    }
}
